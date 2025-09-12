package com.e106.kdkd.auth.controller;


import com.e106.kdkd.auth.dto.request.GoogleLoginRequest;
import com.e106.kdkd.auth.dto.request.RefreshRequest;
import com.e106.kdkd.auth.dto.response.AuthResponse;
import com.e106.kdkd.auth.service.GoogleTokenVerifierService;
import com.e106.kdkd.global.common.entity.User;
import com.e106.kdkd.global.util.JWTService;
import com.e106.kdkd.global.util.RefreshTokenService;
import com.e106.kdkd.users.repository.UserRepository;
import com.e106.kdkd.users.service.UserService;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdToken;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.io.IOException;
import java.security.GeneralSecurityException;
import java.util.Map;
import java.util.Optional;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Tag(name = "Auth", description = "인증 관련 API")
@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
public class AuthController {

    private final GoogleTokenVerifierService googleVerifier;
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
        try {
            String idToken = req.getIdToken();

            // 1) Google id_token 검증
            GoogleIdToken.Payload payload = googleVerifier.verify(idToken);

            // 2) payload에서 정보 추출
            String googleSub = payload.getSubject();
            String email = payload.getEmail();
            String name = payload.get("name") != null ? payload.get("name").toString() : null;
            boolean emailVerified = Boolean.TRUE.equals(payload.getEmailVerified());

            if (email == null || !emailVerified) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body(Map.of("error", "email_not_verified"));
            }

            // 3) 사용자 처리 (익명화 정책 포함)
            User user = userService.findOrCreateForGoogleAnonymize(googleSub, email, name,
                emailVerified);

            // 4) 토큰 발급
            String accessToken = jwtService.createAccessToken(user);
            String refreshToken = refreshTokenService.createAndSave(user.getUserUuid());

            long expiresIn = 0L;
            try {
                var parsed = jwtService.parseToken(accessToken);
                var exp = parsed.getBody().getExpiration();
                if (exp != null) {
                    expiresIn = (exp.getTime() - System.currentTimeMillis()) / 1000L;
                    if (expiresIn < 0) {
                        expiresIn = 0L;
                    }
                }
            } catch (Exception ignored) {
            }

            AuthResponse resp = AuthResponse.builder()
                .accessToken(accessToken)
                .refreshToken(refreshToken)
                .userUuid(user.getUserUuid())
                .expiresIn(expiresIn)
                .build();

            return ResponseEntity.ok(resp);

        } catch (IllegalArgumentException ex) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                .body(Map.of("error", "invalid_request"));
        } catch (GeneralSecurityException | IOException ex) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                .body(Map.of("error", "invalid_google_token"));
        } catch (IllegalStateException ex) {
            return ResponseEntity.status(HttpStatus.CONFLICT)
                .body(Map.of("error", "email_conflict"));
        } catch (Exception ex) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                .body(Map.of("error", "internal_server_error"));
        }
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
