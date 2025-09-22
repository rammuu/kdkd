package com.e106.kdkd.ssafy.controller;

import com.e106.kdkd.ssafy.dto.ResponseEnvelope;
import com.e106.kdkd.ssafy.dto.card.CreateCreditCardProductRec;
import com.e106.kdkd.ssafy.dto.card.CreateCreditCardProductRequest;
import com.e106.kdkd.ssafy.dto.card.CreateCreditCardRec;
import com.e106.kdkd.ssafy.dto.card.CreateCreditCardRequest;
import com.e106.kdkd.ssafy.dto.card.SignUpCreditCardRec;
import com.e106.kdkd.ssafy.service.CreditCardService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.util.List;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RequiredArgsConstructor
@RestController
@RequestMapping("/api/ssafy/credit-card")
@Tag(name = "Ssafy Card API", description = "카드관련 API")
public class CreditCardController {

    private final CreditCardService creditCardService;

    @Operation(summary = "신용카드 발급(사용자별)")
    @PostMapping("/register")
    public ResponseEntity<ResponseEnvelope<CreateCreditCardRec>> createCreditCard(
        @Parameter(description = "신용카드 발급 요청 바디", required = true)
        @RequestBody CreateCreditCardRequest request,
        @AuthenticationPrincipal(expression = "userUuid") String userUuid
    ) {
        var res = creditCardService.createCreditCard(request, userUuid);
        return ResponseEntity.ok(res);
    }

    @Operation(summary = "가입된 신용카드 목록 조회")
    @GetMapping("/sign-up-list")
    public ResponseEntity<ResponseEnvelope<List<SignUpCreditCardRec>>> inquireSignUpCreditCardList(
        @AuthenticationPrincipal(expression = "userUuid") String userUuid
    ) {
        var res = creditCardService.inquireSignUpCreditCardList(userUuid);
        return ResponseEntity.ok(res);
    }

    @Operation(summary = "신용카드 상품 목록 조회")
    @GetMapping("/list")
    public ResponseEntity<ResponseEnvelope<List<CreateCreditCardProductRec>>> inquireCreditCardList() {
        var res = creditCardService.inquireCreditCardList();
        return ResponseEntity.ok(res);
    }

    @Operation(summary = "신용카드 상품 생성")
    @PostMapping("/product")
    public ResponseEntity<ResponseEnvelope<CreateCreditCardProductRec>> createCreditCardProduct(
        @Parameter(description = "신용카드 상품 생성 요청 바디", required = true)
        @RequestBody CreateCreditCardProductRequest request
    ) {
        var res = creditCardService.createCreditCardProduct(request);
        return ResponseEntity.ok(res);
    }

    @GetMapping("/issuers")
    @Operation(
        summary = "카드 발급사 코드 목록 조회"
    )
    public ResponseEntity<?> inquireCardIssuerCodesList() {
        return ResponseEntity.ok(creditCardService.inquireCardIssuerCodesList());
    }
}
