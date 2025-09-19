package com.e106.kdkd.account.controller;

import com.e106.kdkd.account.dto.AutoTransferCreateRequest;
import com.e106.kdkd.account.service.AutoTransferService;
import com.e106.kdkd.global.security.CustomPrincipal;
import io.swagger.v3.oas.annotations.Operation;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RequiredArgsConstructor
@RestController
@RequestMapping("/api/auto-transfers")
public class AutoTransferController {

    private final AutoTransferService autoTransferService;

    @PostMapping("/register")
    @Operation(summary = "자녀 자동이체 규칙 등록")
    public ResponseEntity<?> register(@RequestBody @Valid AutoTransferCreateRequest request,
        @AuthenticationPrincipal CustomPrincipal principal) {
        String parentUuid = principal.userUuid(); // UUID만 안전하게 추출

        return ResponseEntity.ok(autoTransferService.create(parentUuid, request));
    }
}
