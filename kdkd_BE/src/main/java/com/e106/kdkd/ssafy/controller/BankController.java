package com.e106.kdkd.ssafy.controller;

import com.e106.kdkd.ssafy.dto.*;
import com.e106.kdkd.ssafy.service.BankService;
import com.e106.kdkd.ssafy.util.BankApiException;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import com.e106.kdkd.ssafy.dto.DemandDepositAccountBalance;

import java.util.List;

@RestController
@RequestMapping("/api/banks")
@RequiredArgsConstructor
@Tag(name = "Ssafy Bank API")
public class BankController {

    private final BankService bankService;

    @io.swagger.v3.oas.annotations.Operation(summary = "수시입출금 계좌 해지")
    @PostMapping("/demand-deposit/account/delete")
    public ResponseEntity<ResponseEnvelope<DemandDepositAccountDeleteRec>> deleteDemandDepositAccount(
            @io.swagger.v3.oas.annotations.Parameter(description = "해지할 계좌번호", required = true, example = "0018770964252220")
            @RequestParam String accountNo,
            @io.swagger.v3.oas.annotations.Parameter(description = "잔액 환급 계좌번호", required = true, example = "0324003842129948")
            @RequestParam String refundAccountNo
    ) {
        var res = bankService.deleteDemandDepositAccount(accountNo, refundAccountNo);
        return ResponseEntity.ok(res);
    }

    @io.swagger.v3.oas.annotations.Operation(summary = "수시입출금 거래 단건 조회")
    @GetMapping("/demand-deposit/account/transaction")
    public ResponseEntity<ResponseEnvelope<TransactionHistoryItem>> inquireTransactionHistory(
            @io.swagger.v3.oas.annotations.Parameter(description = "계좌번호", required = true, example = "0016174648358792")
            @RequestParam String accountNo,
            @io.swagger.v3.oas.annotations.Parameter(description = "거래고유번호", required = true, example = "61")
            @RequestParam String transactionUniqueNo
    ) {
        var res = bankService.inquireTransactionHistory(accountNo, transactionUniqueNo);
        return ResponseEntity.ok(res);
    }

    @io.swagger.v3.oas.annotations.Operation(summary = "수시입출금 거래내역 조회")
    @GetMapping("/demand-deposit/account/transactions")
    public ResponseEntity<ResponseEnvelope<TransactionHistoryRec>> inquireTransactionHistoryList(
            @io.swagger.v3.oas.annotations.Parameter(description = "계좌번호", required = true, example = "0016174648358792")
            @RequestParam String accountNo,
            @io.swagger.v3.oas.annotations.Parameter(description = "조회 시작일(yyyymmdd)", required = true, example = "20240101")
            @RequestParam String startDate,
            @io.swagger.v3.oas.annotations.Parameter(description = "조회 종료일(yyyymmdd)", required = true, example = "20241231")
            @RequestParam String endDate,
            @io.swagger.v3.oas.annotations.Parameter(description = "거래유형: A(전체)/1(입금)/2(출금)", required = true, example = "A")
            @RequestParam String transactionType,
            @io.swagger.v3.oas.annotations.Parameter(description = "정렬: ASC/DESC", required = true, example = "ASC")
            @RequestParam String orderByType
    ) {
        var res = bankService.inquireTransactionHistoryList(accountNo, startDate, endDate, transactionType, orderByType);
        return ResponseEntity.ok(res);
    }

    @io.swagger.v3.oas.annotations.Operation(summary = "수시입출금 계좌 이체")
    @PostMapping("/demand-deposit/account/transfer")
    public ResponseEntity<ResponseEnvelope<List<DemandDepositAccountTransferItem>>> updateDemandDepositAccountTransfer(
            @io.swagger.v3.oas.annotations.Parameter(description = "입금(수신) 계좌번호", required = true, example = "0204667768182760")
            @RequestParam String depositAccountNo,
            @io.swagger.v3.oas.annotations.Parameter(description = "입금(수신) 거래 요약", required = true, example = "(수시입출금) : 입금(이체)")
            @RequestParam String depositTransactionSummary,
            @io.swagger.v3.oas.annotations.Parameter(description = "이체 금액(원)", required = true, example = "10000000")
            @RequestParam String transactionBalance,
            @io.swagger.v3.oas.annotations.Parameter(description = "출금(송신) 계좌번호", required = true, example = "0016174648358792")
            @RequestParam String withdrawalAccountNo,
            @io.swagger.v3.oas.annotations.Parameter(description = "출금(송신) 거래 요약", required = true, example = "(수시입출금) : 출금(이체)")
            @RequestParam String withdrawalTransactionSummary
    ) {
        var res = bankService.updateDemandDepositAccountTransfer(
                depositAccountNo, depositTransactionSummary, transactionBalance, withdrawalAccountNo, withdrawalTransactionSummary
        );
        return ResponseEntity.ok(res);
    }

    @io.swagger.v3.oas.annotations.Operation(summary = "수시입출금 계좌 출금")
    @PostMapping("/demand-deposit/account/withdrawal")
    public ResponseEntity<ResponseEnvelope<DemandDepositAccountWithdrawalRec>> updateDemandDepositAccountWithdrawal(
            @io.swagger.v3.oas.annotations.Parameter(description = "출금 계좌번호", required = true, example = "0016174648358792")
            @RequestParam String accountNo,
            @io.swagger.v3.oas.annotations.Parameter(description = "거래 금액(원)", required = true, example = "100000")
            @RequestParam String transactionBalance,
            @io.swagger.v3.oas.annotations.Parameter(description = "거래 요약", required = true, example = "(수시입출금) : 출금")
            @RequestParam String transactionSummary
    ) {
        var res = bankService.updateDemandDepositAccountWithdrawal(accountNo, transactionBalance, transactionSummary);
        return ResponseEntity.ok(res);
    }


    @Operation(summary = "수시입출금 계좌 입금")
    @GetMapping("/demand-deposit/account/deposit")
    public ResponseEntity<ResponseEnvelope<DemandDepositAccountDepositRec>> updateDemandDepositAccountDeposit(
            @Parameter(description = "입금 계좌번호", required = true, example = "0016174648358792")
            @RequestParam String accountNo,
            @Parameter(description = "거래 금액(원)", required = true, example = "100000000")
            @RequestParam String transactionBalance,
            @Parameter(description = "거래 요약", required = true, example = "(수시입출금) : 입금")
            @RequestParam String transactionSummary
    ) {
        var res = bankService.updateDemandDepositAccountDeposit(accountNo, transactionBalance, transactionSummary);
        return ResponseEntity.ok(res);
    }

    @Operation(summary = "수시입출금 계좌 잔액 조회")
    @GetMapping("/demand-deposit/account/balance")
    public ResponseEntity<ResponseEnvelope<DemandDepositAccountBalance>> inquireDemandDepositAccountBalance(
            @Parameter(description = "조회할 계좌번호", example = "0016174648358792", required = true)
            @RequestParam String accountNo
    ) {
        var res = bankService.inquireDemandDepositAccountBalance(accountNo);
        return ResponseEntity.ok(res);
    }

    @Operation(summary = "수시입출금 계좌 소유주명 조회")
    @GetMapping("/demand-deposit/account/holder")
    public ResponseEntity<ResponseEnvelope<DemandDepositAccountHolder>> inquireDemandDepositAccountHolderName(
            @Parameter(description = "조회할 계좌번호", required = true, example = "0016174648358792")
            @RequestParam String accountNo
    ) {
        var res = bankService.inquireDemandDepositAccountHolderName(accountNo);
        return ResponseEntity.ok(res);
    }


    @Operation(summary = "수시입출금 계좌 목록 조회")
    @GetMapping("/demand-deposit/accounts")
    public ResponseEntity<ResponseEnvelope<List<DemandDepositAccountItem>>> inquireDemandDepositAccountList() {
        var res = bankService.inquireDemandDepositAccountList();
        return ResponseEntity.ok(res);
    }

    @Operation(summary = "수시입출금 상품 목록 조회")
    @GetMapping("/demand-deposit/list")
    public ResponseEntity<ResponseEnvelope<List<CreateDemandDepositRec>>> inquireDemandDepositList() {
        var res = bankService.inquireDemandDepositList();
        return ResponseEntity.ok(res);
    }

    @Operation(
            summary = "수시입출금 상품 등록",
            description = "SSAFY OpenAPI - createDemandDeposit 호출"
    )
    @ApiResponse(responseCode = "200", description = "정상 처리",
            content = @Content(schema = @Schema(implementation = CreateDemandDepositRec.class)))
    @PostMapping("/demand-deposit") // 예: /api/bank/demand-deposit?bankCode=001&accountName=...&accountDescription=...
    public ResponseEntity<ResponseEnvelope<CreateDemandDepositRec>> createDemandDeposit(
            @Parameter(description = "은행 코드")
            @RequestParam String bankCode,
            @Parameter(description = "상품명")
            @RequestParam String accountName,
            @Parameter(description = "상품설명")
            @RequestParam String accountDescription
    ) {
        var res = bankService.createDemandDeposit(bankCode, accountName, accountDescription);
        return ResponseEntity.ok(res);
    }

    @Operation(summary = "수시입출금 계좌 생성")
    @PostMapping("/demand-deposit/account")
    public ResponseEntity<ResponseEnvelope<CreateDemandDepositAccountRec>> createDemandDepositAccount(
            @Parameter(description = "상품/계좌 유형 고유번호", required = true)
            @RequestParam String accountTypeUniqueNo
    ) {
        var res = bankService.createDemandDepositAccount(accountTypeUniqueNo);
        return ResponseEntity.ok(res);
    }

    // 기존 createDemandDepositAccount(...) 및 @ExceptionHandler(BankApiException) 유지
    @ExceptionHandler(BankApiException.class)
    public ResponseEntity<ResponseEnvelope<?>> handleBankApiException(BankApiException e) {
        return ResponseEntity.badRequest().body(e.getErrorResponse());
    }

}
