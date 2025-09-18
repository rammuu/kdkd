package com.e106.kdkd.bank.service;

import com.e106.kdkd.account.repository.AccountRepository;
import com.e106.kdkd.bank.dto.AccountCreateRequest;
import com.e106.kdkd.bank.dto.AccountCreateResponse;
import com.e106.kdkd.global.common.entity.Account;
import com.e106.kdkd.global.common.entity.User;
import com.e106.kdkd.users.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class BankAccountServiceImpl implements BankAccountService {

    private final AccountRepository accountRepository;
    private final UserRepository userRepository;

    @Override
    @Transactional
    public AccountCreateResponse createAccount(AccountCreateRequest request) {
        // 1) user 조회
        User user = userRepository.findById(request.getUserUuid())
            .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 userUuid 입니다."));

        // 2) Account 엔티티 생성 (totalUsePayment = 0)
        Account account = Account.builder()
            .user(user)
            .accountNumber(request.getAccountNumber())
            .accountPassword(request.getAccountPassword())
            .bankName(request.getBankName())
            .totalUsePayment(0)
            .build();

        try {
            Account saved = accountRepository.save(account);

            return AccountCreateResponse.builder()
                .accountSeq(saved.getAccountSeq())
                .userUuid(user.getUserUuid())
                .bankName(saved.getBankName())
                .totalUsePayment(saved.getTotalUsePayment())
                .build();

        } catch (DataIntegrityViolationException e) {
            // UNIQUE 제약(계좌번호 중복 등) 충돌 케이스 처리
            throw new IllegalStateException("이미 존재하는 계좌번호입니다.", e);
        }
    }
}
