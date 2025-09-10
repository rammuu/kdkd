package com.e106.kdkd.ssafy.service;

import com.e106.kdkd.ssafy.dto.*;

import java.util.List;

public interface BankService {
    ResponseEnvelope<CreateDemandDepositAccountRec> createDemandDepositAccount(String accountTypeUniqueNo);
    ResponseEnvelope<CreateDemandDepositRec> createDemandDeposit(String bankCode, String accountName, String accountDescription);
    ResponseEnvelope<List<CreateDemandDepositRec>> inquireDemandDepositList();
    ResponseEnvelope<java.util.List<DemandDepositAccountItem>> inquireDemandDepositAccountList();
    ResponseEnvelope<DemandDepositAccountHolder> inquireDemandDepositAccountHolderName(String accountNo);
}
