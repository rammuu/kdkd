package com.e106.kdkd.ssafy.controller;

import com.e106.kdkd.ssafy.dto.ResponseEnvelope;
import com.e106.kdkd.ssafy.dto.accountauth.OpenAccountAuthRec;
import com.e106.kdkd.ssafy.service.BankService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/accountAuth")
@RequiredArgsConstructor
public class AccountAuthController {

    private final BankService bankService;

    @PostMapping("/openAccountAuth")
    public ResponseEnvelope<OpenAccountAuthRec> openAccountAuth(@RequestParam String accountNo) {
        return bankService.openAccountAuth(accountNo);
    }

    @PostMapping("/checkAuthCode")
    public String checkAuthCode(@RequestParam String accountNo,
        @RequestParam String authCode) {
        return bankService.checkAuthCode(accountNo, authCode);
    }
}
