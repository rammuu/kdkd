package com.e106.kdkd.ssafy.controller;

import com.e106.kdkd.ssafy.dto.ResponseEnvelope;
import com.e106.kdkd.ssafy.dto.accountauth.OpenAccountAuthRec;
import com.e106.kdkd.ssafy.service.BankService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/accountAuth")
@RequiredArgsConstructor
@Tag(name = "Ssafy Bank 1원 인증")
public class AccountAuthController {

    private final BankService bankService;

    @Operation(summary = "1원 송금")
    @PostMapping("/openAccountAuth")
    public ResponseEnvelope<OpenAccountAuthRec> openAccountAuth(@RequestParam String accountNo) {
        return bankService.openAccountAuth(accountNo);
    }

    @PostMapping("/checkAuthCode")
    @Operation(summary = "1원 검증")
    public String checkAuthCode(@RequestParam String accountNo,
        @RequestParam String authCode) {
        return bankService.checkAuthCode(accountNo, authCode);
    }
}
