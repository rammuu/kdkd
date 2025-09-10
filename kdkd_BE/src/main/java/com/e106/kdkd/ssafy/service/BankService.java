package com.e106.kdkd.ssafy.service;

import com.e106.kdkd.ssafy.dto.CreateDemandDepositAccountRec;
import com.e106.kdkd.ssafy.dto.CreateDemandDepositRec;
import com.e106.kdkd.ssafy.dto.ResponseEnvelope;

public interface BankService {
    ResponseEnvelope<CreateDemandDepositAccountRec> createDemandDepositAccount(String accountTypeUniqueNo);
    ResponseEnvelope<CreateDemandDepositRec> createDemandDeposit(String bankCode, String accountName, String accountDescription);
}
