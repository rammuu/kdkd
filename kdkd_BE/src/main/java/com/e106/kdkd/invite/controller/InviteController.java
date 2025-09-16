package com.e106.kdkd.invite.controller;

import com.e106.kdkd.invite.dto.ActivateInviteResponse;
import com.e106.kdkd.invite.dto.CreateInviteCodeResponse;
import com.e106.kdkd.invite.service.InviteCodeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@Tag(name = "관계 연결 컨트롤러", description = "연결 관계 코드 관련 API 엔드포인트")
@RestController
@RequiredArgsConstructor
@RequestMapping("/invites")
public class InviteController {

    private final InviteCodeService service;

    // 부모: 코드 발급/재발급 (기존 코드가 있으면 삭제 후 새로 발급)
    @Operation(summary = "부모 코드 생성 API")
    @PostMapping("/code")
    public ResponseEntity<CreateInviteCodeResponse> create(
        @AuthenticationPrincipal Object principal) {
        String parentUuid = principal.toString();
        return ResponseEntity.ok(service.createCode(parentUuid, 600L));
    }

    // 자녀: 코드 사용(1회용) → 부모-자녀 연결
    @Operation(summary = "부모 코드 입력으로 자녀 등록 API")
    @PostMapping("/activate")
    public ResponseEntity<ActivateInviteResponse> activate(@RequestParam String code,
        @AuthenticationPrincipal Object principal) {
        String childUuid = principal.toString();
        return ResponseEntity.ok(service.activate(code, childUuid));
    }
}
