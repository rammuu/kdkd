package com.e106.kdkd.bank.controller;

import com.e106.kdkd.bank.dto.AccountCreateRequest;
import com.e106.kdkd.bank.dto.AccountCreateResponse;
import com.e106.kdkd.bank.dto.AccountDeleteRequest;
import com.e106.kdkd.bank.dto.CardIssueByNumberRequest;
import com.e106.kdkd.bank.dto.CardIssueResponse;
import com.e106.kdkd.bank.service.BankAccountService;
import com.e106.kdkd.global.security.CustomPrincipal;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.DeleteMapping;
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

    @DeleteMapping("/delete")
    @Operation(summary = "우리DB에서 계좌 삭제 (Hard Delete)")
    public ResponseEntity<?> deleteAccount(
        @RequestBody @Valid AccountDeleteRequest request,
        @AuthenticationPrincipal CustomPrincipal principal) {

        String userUuid = principal.userUuid();
        bankAccountService.delete(userUuid, request);
        return ResponseEntity.ok(Map.of("message", "계좌가 삭제되었습니다."));
    }

    @PostMapping("/account-first")
    public ResponseEntity<CardIssueResponse> issueCardByAccountNumber(@Valid @RequestBody CardIssueByNumberRequest request, @AuthenticationPrincipal CustomPrincipal principal
        ) {
        String userUuid = principal.userUuid();
        return ResponseEntity.ok(
            bankAccountService.issueCreditCardByAccountNumber(request.getAccountNumber(), userUuid)
        );
    }

    @PostMapping("/account-second")
    @Operation(summary = "우리DB에 계좌 생성 1단계")
    public ResponseEntity<AccountCreateResponse> createAccount(
        @Valid @RequestBody AccountCreateRequest request) {
        AccountCreateResponse resp = bankAccountService.createAccount(request);
        return ResponseEntity.ok(resp);
    }
}
