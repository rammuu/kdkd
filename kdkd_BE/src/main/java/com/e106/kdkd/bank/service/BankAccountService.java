package com.e106.kdkd.bank.service;

import com.e106.kdkd.bank.dto.AccountCreateRequest;
import com.e106.kdkd.bank.dto.AccountCreateResponse;
import com.e106.kdkd.bank.dto.AccountDeleteRequest;
import com.e106.kdkd.bank.dto.CardIssueResponse;

public interface BankAccountService {

    AccountCreateResponse createAccount(AccountCreateRequest request);

    CardIssueResponse issueCreditCardByAccountNumber(String accountNumber, String userUuid);
    void delete(String userUuid, AccountDeleteRequest request);
}
