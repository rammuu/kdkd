package com.e106.kdkd.auth.controller;


import com.e106.kdkd.auth.dto.internal.TempSignupData;
import com.e106.kdkd.auth.dto.request.GoogleLoginRequest;
import com.e106.kdkd.auth.dto.request.OnboardRequest;
import com.e106.kdkd.auth.dto.request.RefreshRequest;
import com.e106.kdkd.auth.dto.response.AuthResponse;
import com.e106.kdkd.auth.dto.response.SignupTokenResponse;
import com.e106.kdkd.auth.service.GoogleTokenVerifierService;
import com.e106.kdkd.auth.service.TempSignupService;
import com.e106.kdkd.global.common.entity.User;
import com.e106.kdkd.global.common.enums.Provider;
import com.e106.kdkd.global.util.JWTService;
import com.e106.kdkd.global.util.RefreshTokenService;
import com.e106.kdkd.users.repository.UserRepository;
import com.e106.kdkd.users.service.UserService;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdToken;
import com.google.api.client.json.gson.GsonFactory;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.io.IOException;
import java.security.GeneralSecurityException;
import java.time.Instant;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Tag(name = "Auth", description = "인증 관련 API")
@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
@Slf4j
public class AuthController {

    private final GoogleTokenVerifierService googleVerifier;
    //    private final GoogleJwtVerifierService googleVerifier;
    private final TempSignupService tempSignupService;
    private final UserService userService;
    private final JWTService jwtService;
    private final RefreshTokenService refreshTokenService;
    private final UserRepository userRepository;

    @Operation(
        summary = "구글 로그인 (idToken)",
        description = "클라이언트에서 발급받은 Google id_token 을 서버로 전달하여 검증하고, " +
            "검증 성공 시 서비스 전용 accessToken(짧음)과 refreshToken(장기)을 발급합니다. " +
            "자동 회원가입(익명화 정책 적용 포함)이 진행됩니다."
    )
    @PostMapping("/login/google")
    public ResponseEntity<?> googleLogin(@Valid @RequestBody GoogleLoginRequest req) {
        String raw = req.getIdToken();
        if (raw == null || raw.isBlank()) {
            return ResponseEntity.badRequest().body(Map.of("error", "idToken_required"));
        }
        String idToken = raw.trim();

        // dev용 디버깅: 길이/앞뒤 일부만 찍음(운영에서는 비활성화)
        log.debug("received idToken length={}, start={}..., end={}...",
            idToken.length(),
            idToken.length() > 20 ? idToken.substring(0, 10) : idToken,
            idToken.length() > 20 ? idToken.substring(idToken.length() - 10) : idToken
        );

        try {

            // 1) Google id_token 검증
            GoogleIdToken.Payload payload = googleVerifier.verify(idToken);
            System.out.println("aud: " + payload.getAudience()); // 또는 payload.get("aud")
            System.out.println("sub: " + payload.getSubject());
            System.out.println("email: " + payload.getEmail());

            // 2) payload에서 정보 추출
            String googleSub = payload.getSubject();
            String email = payload.getEmail();
            boolean emailVerified = Boolean.TRUE.equals(payload.getEmailVerified());

            if (!emailVerified) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body(Map.of("error", "email_not_verified"));
            }

            // 1) 기존 사용자 체크 (활성 사용자만)
            Optional<User> existing = userRepository.findByProviderAndProviderIdAndDeletedAtIsNull(
                Provider.GOOGLE, googleSub);
            if (existing.isPresent()) {
                User user = existing.get();
                String access = jwtService.createAccessToken(user);
                String refresh = refreshTokenService.createAndSave(user.getUserUuid());

                long expiresInSec =
                    (jwtService.parseToken(access).getBody().getExpiration().getTime()
                        - Instant.now().toEpochMilli()) / 1000;
                AuthResponse resp = AuthResponse.builder()
                    .accessToken(access)
                    .refreshToken(refresh)
                    .userUuid(user.getUserUuid())
                    .expiresIn(expiresInSec)
                    .build();
                return ResponseEntity.ok(resp);
            }

            // 2) 신규: 임시 signup token 생성
            String signupToken = tempSignupService.createAndSave(googleSub, email);
            SignupTokenResponse resp = SignupTokenResponse.builder()
                .onboardingRequired(true)
                .signupToken(signupToken)
                .isNewUser(true)
                .build();
            return ResponseEntity.ok(resp);

        } catch (IllegalArgumentException ex) {
            return ResponseEntity.badRequest().body(Map.of("error", ex.getMessage()));
        } catch (Exception ex) {
            // google token 검증 실패, 네트워크 문제 등
            log.warn("google verify failed: {}", ex.getMessage(), ex); // dev에서만 찍도록 로깅 레벨/프로파일 관리
            return ResponseEntity.status(401)
                .body(Map.of("error", "invalid_google_token", "detail", ex.getMessage()));
        }
    }

    @PostMapping("/google")
    public ResponseEntity<Map<String, Object>> loginWithGoogle(
        @RequestHeader("Authorization") String authorizationHeader
    ) {
        if (authorizationHeader == null || !authorizationHeader.startsWith("Bearer ")) {
            return ResponseEntity.badRequest().body(Map.of(
                "status", 400,
                "message", "Authorization 헤더 형식이 잘못되었습니다."
            ));
        }

        String idToken = authorizationHeader.substring(7);

        // (디버그) 파싱 정보 출력 (이미 GoogleTokenVerifierService에도 로그가 있음)
        try {
            GoogleIdToken parsed = GoogleIdToken.parse(GsonFactory.getDefaultInstance(), idToken);
            GoogleIdToken.Payload p = parsed.getPayload();
            log.info("Parsed idToken aud={} azp={} email={} email_verified={} exp={}",
                p.get("aud"), p.getAuthorizedParty(), p.getEmail(), p.get("email_verified"),
                p.getExpirationTimeSeconds());
        } catch (Exception e) {
            log.warn("idToken parse 실패: {}", e.getMessage());
        }

        GoogleIdToken.Payload payload;
        try {
            payload = googleVerifier.verify(
                idToken); // 이 메서드는 GeneralSecurityException, IOException throws 함
        } catch (GeneralSecurityException | IOException e) {
            log.error("Google token verification error (security/io): {}", e.getMessage(), e);
            return ResponseEntity.status(500).body(Map.of(
                "status", 500,
                "message", "Google token verification error",
                "detail", e.getMessage()
            ));
        }

        // 이메일 획득
        String email = payload.getEmail();
        String name = (String) payload.get("name");
        String sub = payload.getSubject(); // google sub (optional to store)

        // 사용자 조회/생성: (동시성/중복 대비는 UserService로 추출 권장)
        User user;
        try {
            user = userRepository.findByEmail(email)
                .orElseGet(() -> userRepository.save(User.builder()
                    .email(email)
                    .name(name)
                    // .userUuid(UUID.randomUUID().toString()) or handled by @PrePersist
                    .build()));
        } catch (Exception e) {
            log.error("DB 저장 실패: {}", e.getMessage(), e);
            return ResponseEntity.status(500).body(Map.of(
                "status", 500,
                "message", "DB 저장 실패: " + e.getMessage()
            ));
        }

        // Access token 생성 (JWTService는 userUuid를 sub로 사용하므로 user.getUserUuid() 필요)
        String accessToken = jwtService.createAccessToken(user);

        // Refresh token 생성 및 저장 (RefreshTokenService가 Redis에 저장)
        String refreshToken = refreshTokenService.createAndSave(user.getUserUuid());

        // 응답: 모바일 클라이언트라면 body에 token 제공, 웹이라면 httpOnly cookie 권장
        Map<String, Object> data = Map.of(
            "accessToken", accessToken,
            "refreshToken", refreshToken,
            "userUuid", user.getUserUuid()
        );

        Map<String, Object> resp = Map.of(
            "message", "로그인 성공",
            "data", data
        );

        return ResponseEntity.ok(resp);
    }

    @Operation(summary = "온보딩 완료", description = "signupToken과 사용자가 입력한 정보(role, name, birthdate)를 받아 실제 계정을 생성하고 토큰을 발급합니다.")
    @PostMapping("/onboard")
    public ResponseEntity<?> onboard(@Valid @RequestBody OnboardRequest req) {
        // 1) signupToken 검증 및 소비
        Optional<TempSignupData> opt = tempSignupService.verifyAndConsume(req.getSignupToken());
        if (opt.isEmpty()) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                .body(Map.of("error", "invalid_or_expired_signup_token"));
        }
        TempSignupData signup = opt.get();

        // 2) 이메일 충돌 체크 (활성 계정)
        if (userRepository.existsByEmailAndDeletedAtIsNull(signup.getEmail())) {
            return ResponseEntity.status(HttpStatus.CONFLICT)
                .body(Map.of("error", "email_conflict"));
        }
        // 3) 실제 사용자 생성
        User user = User.builder()
            .userUuid(UUID.randomUUID().toString())
            .provider(Provider.GOOGLE)
            .providerId(signup.getGoogleSub())
            .email(signup.getEmail())
            .name(req.getName())
            .birthdate(req.getBirthdate() == null ? null : req.getBirthdate())
            .role(req.getRole())
            .build();

        try {
            userRepository.save(user);
        } catch (DataIntegrityViolationException ex) {
            // 경쟁 상태: 다른 프로세스가 동일 이메일로 생성했을 수 있음
            return ResponseEntity.status(HttpStatus.CONFLICT)
                .body(Map.of("error", "email_conflict"));
        }

        // 4) 토큰 발급 (새로 생성)
        String access = jwtService.createAccessToken(user);
        String refresh = refreshTokenService.createAndSave(user.getUserUuid());
        long expiresInSec =
            (jwtService.parseToken(access).getBody().getExpiration().getTime() - Instant.now()
                .toEpochMilli()) / 1000;
        AuthResponse resp = AuthResponse.builder()
            .accessToken(access)
            .refreshToken(refresh)
            .userUuid(user.getUserUuid())
            .expiresIn(expiresInSec)
            .build();

        return ResponseEntity.ok(resp);
    }

    @Operation(
        summary = "리프레시 토큰으로 Access 재발급",
        description = "클라이언트가 보유한 refreshToken 을 전달하면 서버에서 유효성 검증 후 " +
            "새로운 refreshToken 과 accessToken을 발급합니다."
    )
    @PostMapping("/refresh")
    public ResponseEntity<?> refresh(@Valid @RequestBody RefreshRequest req) {
        String rawRefresh = req.getRefreshToken();
        Optional<RefreshTokenService.RefreshTokenData> opt = refreshTokenService.verifyAndGet(
            rawRefresh);
        if (opt.isEmpty()) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                .body(Map.of("error", "invalid_refresh_token"));
        }

        String userUuid = opt.get().getUserUuid();
        User user = userRepository.findById(userUuid).orElse(null);
        if (user == null) {
            refreshTokenService.deleteByRawToken(rawRefresh);
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                .body(Map.of("error", "user_not_found"));
        }

        String newRefresh = refreshTokenService.rotate(rawRefresh, userUuid);
        String newAccess = jwtService.createAccessToken(user);

        AuthResponse resp = AuthResponse.builder()
            .accessToken(newAccess)
            .refreshToken(newRefresh)
            .userUuid(user.getUserUuid())
            .expiresIn((jwtService.parseToken(newAccess).getBody().getExpiration().getTime()
                - System.currentTimeMillis()) / 1000L)
            .build();

        return ResponseEntity.ok(resp);
    }

    @Operation(
        summary = "로그아웃 (토큰/사용자 기준)",
        description = "refreshToken 이 바디에 있으면 해당 토큰만 삭제합니다. " +
            "refreshToken 이 없고 userUuid 가 주어지면 해당 사용자의 모든 refresh 토큰을 삭제합니다."
    )
    @PostMapping("/logout")
    public ResponseEntity<?> logout(@RequestBody Map<String, String> body) {
        String rawRefresh = body.get("refreshToken");
        String userUuid = body.get("userUuid");
        if (rawRefresh == null && userUuid == null) {
            return ResponseEntity.badRequest()
                .body(Map.of("error", "refreshToken or userUuid required"));
        }

        if (rawRefresh != null) {
            refreshTokenService.deleteByRawToken(rawRefresh);
        } else {
            refreshTokenService.deleteAllByUser(userUuid);
        }
        return ResponseEntity.ok(Map.of("msg", "logged_out"));
    }
}


