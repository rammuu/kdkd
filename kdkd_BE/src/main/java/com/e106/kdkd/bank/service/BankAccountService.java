package com.e106.kdkd.bank.service;

import com.e106.kdkd.bank.dto.AccountCreateRequest;
import com.e106.kdkd.bank.dto.AccountCreateResponse;

public interface BankAccountService {

    AccountCreateResponse createAccount(AccountCreateRequest request);
}
