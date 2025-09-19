package com.e106.kdkd.users.controller;

import com.e106.kdkd.global.common.entity.User;
import com.e106.kdkd.global.common.enums.RelatedType;
import com.e106.kdkd.global.security.CustomPrincipal;
import com.e106.kdkd.s3.repository.FileMetadataRepository;
import com.e106.kdkd.s3.service.S3Service;
import com.e106.kdkd.users.dto.response.UserResponse;
import com.e106.kdkd.users.repository.UserRepository;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.time.LocalDate;
import java.time.Period;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

@Tag(name = "유저 API", description = "유저 정보 관련 API")
@RestController
@RequestMapping("/users")
@RequiredArgsConstructor
public class UserController {

    private final UserRepository userRepository;
    private final FileMetadataRepository fileMetadataRepository;
    private final S3Service s3Service;

    @GetMapping("/me")
    public ResponseEntity<?> me(@AuthenticationPrincipal CustomPrincipal principal) {
        if (principal == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body("토큰 없음/인증 실패");
        }

        User user = userRepository.findById(principal.userUuid())
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));

        // age 계산
        LocalDate birthdate = user.getBirthdate();
        int age = 0;
        if (birthdate != null) {
            age = Period.between(birthdate, LocalDate.now()).getYears();
        }

        // 프로필 presigned URL (한 사람당 항상 1건만 유지된다는 전제)
        String profileUrl = fileMetadataRepository
            .findByRelatedTypeAndRelatedUuid(RelatedType.USER_PROFILE, user.getUserUuid())
            .map(s3Service::getPresignUrl)   // S3Service#getPresignUrl(FileMetadata)
            .orElse(null);

        UserResponse body = new UserResponse(
            user.getRole(),
            user.getUserUuid(),
            user.getName(),
            profileUrl,
            age,
            birthdate
        );

        return ResponseEntity.ok(body);
    }

}
