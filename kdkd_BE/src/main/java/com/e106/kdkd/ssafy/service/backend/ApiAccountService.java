package com.e106.kdkd.ssafy.service.backend;

import com.e106.kdkd.global.common.entity.Account;
import com.e106.kdkd.ssafy.dto.DemandDepositAccountBalance;

public interface ApiAccountService {

    DemandDepositAccountBalance inquireDemandDepositAccountBalance(String userKety,
        String accountNo);


    void CustomAccountTransfer(Account withdrawalAccount, Account depositAccount, Long amount,
        String userKey, String depositTransactionSummary, String withdrawalTransactionSummary);

    void updateDemandDepositAccountTransfer(
        String depositAccountNo, String depositTransactionSummary, String transactionBalance,
        String withdrawalAccountNo, String withdrawalTransactionSummary, String userKey);

    void checkCanTransfer(String userKey, String accountNo, Long amount);
}
