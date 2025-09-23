package com.e106.kdkd.account.service;

import com.e106.kdkd.account.repository.AccountRepository;
import com.e106.kdkd.global.common.entity.Account;
import com.e106.kdkd.global.common.entity.AutoTransfer;
import com.e106.kdkd.ssafy.jpa.SsafyUserRepository;
import com.e106.kdkd.ssafy.service.backend.ApiAccountService;
import java.time.LocalDate;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Slf4j
public class AutoTransferRunner {

    private final SsafyUserRepository ssafyUserRepository; // parentUuid -> ssafy_user_key
    private final AccountRepository accountRepository;     // 기본 계좌 조회
    private final ApiAccountService apiAccountService;     // 잔액검증 + 이체

    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void execute(AutoTransfer rule, LocalDate today) {
        String ruleId = rule.getAutoTransferUuid();

        // 1) 부모 SSAFY userKey
        String parentUuid = rule.getRelation().getParent().getUserUuid();
        String parentUserKey = ssafyUserRepository.findSsafyUserKeyByUserUuid(parentUuid)
            .orElseThrow(() -> new IllegalStateException(
                "ssafy_user_key not found for parent=" + parentUuid));

        // 2) 부모/자녀 기본 계좌
        Account withdrawal = accountRepository.findPrimaryByUserUuid(parentUuid)
            .orElseThrow(() -> new IllegalStateException("parent primary account not found"));
        String childUuid = rule.getRelation().getChild().getUserUuid();
        Account deposit = accountRepository.findPrimaryByUserUuid(childUuid)
            .orElseThrow(() -> new IllegalStateException("child primary account not found"));

        // 3) 금액/메모 검증
        Long amount = rule.getAmount();
        if (amount == null || amount <= 0) {
            throw new IllegalArgumentException("amount must be positive");
        }
        String memo = "Auto allowance"; // 외부 API 허용 길이 고려해 짧게

        // 4) 잔액검증 + 이체 (이미 구현한 서비스 재사용)
        apiAccountService.CustomAccountTransfer(
            withdrawal,              // 출금 계좌(부모)
            deposit,                 // 입금 계좌(자녀)
            amount,                  // 금액
            parentUserKey,           // 부모 SSAFY userKey
            memo, memo               // 입/출금 요약
        );

        log.info("[AutoTransfer] success rule={} date={} amount={}", ruleId, today, amount);
    }
}
