package com.e106.kdkd.bank.controller;

import com.e106.kdkd.bank.dto.AccountCreateRequest;
import com.e106.kdkd.bank.dto.AccountCreateResponse;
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
@RequestMapping("/api/bank/accounts")
@Tag(name = "계좌 도메인 컨트롤러")
public class BankAccountController {

    private final BankAccountService bankAccountService;

    @PostMapping
    @Operation(summary = "우리DB에 계좌 생성 1단계")
    public ResponseEntity<AccountCreateResponse> createAccount(
        @Valid @RequestBody AccountCreateRequest request) {
        AccountCreateResponse resp = bankAccountService.createAccount(request);
        return ResponseEntity.ok(resp);
    }
}
