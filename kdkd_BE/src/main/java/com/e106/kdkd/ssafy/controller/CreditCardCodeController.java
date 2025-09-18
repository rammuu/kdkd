package com.e106.kdkd.ssafy.controller;

import com.e106.kdkd.ssafy.service.CreditCardCodeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RequiredArgsConstructor
@RestController
@RequestMapping("/api/ssafy/credit-card")
@Tag(name = "Ssafy Card API", description = "카드관련 API")
public class CreditCardCodeController {

    private final CreditCardCodeService creditCardCodeService;

    @GetMapping("/issuers")
    @Operation(
        summary = "카드 발급사 코드 목록 조회"
    )
    public ResponseEntity<?> inquireCardIssuerCodesList() {
        return ResponseEntity.ok(creditCardCodeService.inquireCardIssuerCodesList());
    }
}
