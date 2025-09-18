package com.e106.kdkd.bank.controller;

import com.e106.kdkd.bank.dto.AccountCreateRequest;
import com.e106.kdkd.bank.dto.AccountCreateResponse;
import com.e106.kdkd.bank.dto.CardIssueByNumberRequest;
import com.e106.kdkd.bank.dto.CardIssueResponse;
import com.e106.kdkd.bank.service.BankAccountService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@RequestMapping("/accounts")
@Tag(name = "계좌 도메인 컨트롤러", description = "계좌 관련 API 엔드포인트")
public class BankAccountController {

    private final BankAccountService bankAccountService;

    @PostMapping("/account-first")
    @Operation(summary = "계좌에 카드 발급/매핑 2단계 (accountNumber로 조회)")
    public ResponseEntity<CardIssueResponse> issueCardByAccountNumber(
        @Valid @RequestBody CardIssueByNumberRequest request
    ) {
        CardIssueResponse resp = bankAccountService.issueCreditCardByAccountNumber(
            request.getAccountNumber());
        return ResponseEntity.ok(resp);
    }

    @PostMapping("/account-second")
    @Operation(summary = "우리DB에 계좌 생성 1단계")
    public ResponseEntity<AccountCreateResponse> createAccount(
        @Valid @RequestBody AccountCreateRequest request) {
        AccountCreateResponse resp = bankAccountService.createAccount(request);
        return ResponseEntity.ok(resp);
    }
}
