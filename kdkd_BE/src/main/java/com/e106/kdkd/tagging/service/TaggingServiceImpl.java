package com.e106.kdkd.tagging.service;

import com.e106.kdkd.account.repository.AccountRepository;
import com.e106.kdkd.global.common.entity.Account;
import com.e106.kdkd.ssafy.jpa.SsafyUserRepository;
import com.e106.kdkd.ssafy.service.backend.ApiAccountService;
import com.e106.kdkd.tagging.dto.request.TagTransferRequest;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Slf4j
@Service
@RequiredArgsConstructor
public class TaggingServiceImpl implements TaggingService {

    private final ApiAccountService apiAccountService;
    private final AccountRepository accountRepository;
    private final SsafyUserRepository ssafyUserRepository;

    @Transactional
    @Override
    public void tagTransfer(TagTransferRequest request, String parentUuid) {
        String childUuid = request.getChildUuid();
        Long amount = request.getAmount();

        Account parentAccount = accountRepository.findByUser_UserUuid(parentUuid);
        Account childAccount = accountRepository.findByUser_UserUuid(childUuid);

        String parentUserKey = ssafyUserRepository.findSsafyUserKeyByUserUuid(parentUuid)
            .orElseThrow(() -> new IllegalArgumentException("사용자의 user Key가 존재하지 않습니다."));

        String depositTransactionSummary = "태깅 입금(이체)";
        String withdrawalTransactionSummary = "태깅 송금(이체)";
        apiAccountService.CustomAccountTransfer(parentAccount, childAccount, amount, parentUserKey,
            depositTransactionSummary, withdrawalTransactionSummary);
    }
}
