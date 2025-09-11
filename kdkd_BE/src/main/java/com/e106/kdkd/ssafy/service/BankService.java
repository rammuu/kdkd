package com.e106.kdkd.ssafy.service;

import com.e106.kdkd.ssafy.dto.*;

import java.util.List;

public interface BankService {
    ResponseEnvelope<CreateDemandDepositAccountRec> createDemandDepositAccount(String accountTypeUniqueNo);
    ResponseEnvelope<CreateDemandDepositRec> createDemandDeposit(String bankCode, String accountName, String accountDescription);
    ResponseEnvelope<List<CreateDemandDepositRec>> inquireDemandDepositList();
    ResponseEnvelope<java.util.List<DemandDepositAccountItem>> inquireDemandDepositAccountList();
    ResponseEnvelope<DemandDepositAccountHolder> inquireDemandDepositAccountHolderName(String accountNo);
    ResponseEnvelope<DemandDepositAccountBalance> inquireDemandDepositAccountBalance(String accountNo);
    ResponseEnvelope<DemandDepositAccountDepositRec> updateDemandDepositAccountDeposit(
            String accountNo, String transactionBalance, String transactionSummary);
    ResponseEnvelope<DemandDepositAccountWithdrawalRec> updateDemandDepositAccountWithdrawal(
            String accountNo, String transactionBalance, String transactionSummary);
    ResponseEnvelope<List<DemandDepositAccountTransferItem>> updateDemandDepositAccountTransfer(
            String depositAccountNo,
            String depositTransactionSummary,
            String transactionBalance,
            String withdrawalAccountNo,
            String withdrawalTransactionSummary
    );
        ResponseEnvelope<TransactionHistoryRec> inquireTransactionHistoryList(
                String accountNo,
                String startDate,
                String endDate,
                String transactionType, // "A"(전체) | "1"(입금) | "2"(출금) 등
                String orderByType      // "ASC" | "DESC"
        );
    ResponseEnvelope<TransactionHistoryItem> inquireTransactionHistory(String accountNo, String transactionUniqueNo);
    ResponseEnvelope<DemandDepositAccountDeleteRec> deleteDemandDepositAccount(
            String accountNo, String refundAccountNo
    );
}
