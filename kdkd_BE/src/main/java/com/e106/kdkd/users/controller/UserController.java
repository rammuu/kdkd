package com.e106.kdkd.users.controller;

import com.e106.kdkd.global.security.CustomPrincipal;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.Map;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Tag(name = "유저 API", description = "유저 정보 관련 API")
@RestController
@RequestMapping("/users")
public class UserController {

    @GetMapping("/me")
    public ResponseEntity<?> me(@AuthenticationPrincipal CustomPrincipal principal) {
        if (principal == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body("토큰 없음/인증 실패");
        }

        return ResponseEntity.ok(Map.of(
            "uuid", principal.userUuid(),
            "email", principal.email(),
            "role", principal.role().name()  // enum이라면 .name() 붙여서 문자열 확인
        ));
    }

}
