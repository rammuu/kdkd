package com.e106.kdkd.ssafy.controller;

import com.e106.kdkd.ssafy.dto.CreateDemandDepositAccountRec;
import com.e106.kdkd.ssafy.dto.CreateDemandDepositRec;
import com.e106.kdkd.ssafy.dto.ResponseEnvelope;
import com.e106.kdkd.ssafy.service.BankService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/banks")
@RequiredArgsConstructor
@Tag(name = "Ssafy Bank API")
public class BankController {

    private final BankService bankService;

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

}
