package com.e106.kdkd.bank.service;

import com.e106.kdkd.account.repository.AccountRepository;
import com.e106.kdkd.bank.dto.AccountCreateRequest;
import com.e106.kdkd.bank.dto.AccountCreateResponse;
import com.e106.kdkd.bank.dto.CardIssueResponse;
import com.e106.kdkd.global.common.entity.Account;
import com.e106.kdkd.global.common.entity.User;
import com.e106.kdkd.ssafy.dto.ResponseEnvelope;
import com.e106.kdkd.ssafy.dto.card.CreateCreditCardRec;
import com.e106.kdkd.ssafy.dto.card.CreateCreditCardRequest;
import com.e106.kdkd.ssafy.service.CreditCardService;
import com.e106.kdkd.users.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class BankAccountServiceImpl implements BankAccountService {

    private final AccountRepository accountRepository;
    private final UserRepository userRepository;
    private final CreditCardService creditCardService;

    @Value("${DEFAULT_CARD_UNIQUE_NO}")
    private String defaultCardUniqueNo;

    @Value("${DEFAULT_WITHDRAWAL_DATE}")
    private String defaultWithdrawalDate;

    @Override
    @Transactional
    public CardIssueResponse issueCreditCardByAccountNumber(String accountNumber) {
        // 1) 우리 DB에서 account_number가 일치하는 row 조회
        Account account = accountRepository.findByAccountNumber(accountNumber)
            .orElseThrow(() -> new IllegalArgumentException("계좌번호가 일치하는 계좌를 찾을 수 없습니다."));

        // 2) 이미 발급된 경우 정책에 따라 처리 (여기서는 기존 정보 반환)
        if (account.getVirtualCard() != null && !account.getVirtualCard().isEmpty()) {
            return CardIssueResponse.builder()
                .cardNo(account.getVirtualCard())
                .cvc(account.getVirtualCardCvc())
                .build();
        }

        // 3) SSAFY 카드 발급 요청 바디 구성
        CreateCreditCardRequest ssafyReq = CreateCreditCardRequest.builder()
            .cardUniqueNo(defaultCardUniqueNo)           // ENV 고정
            .withdrawalDate(defaultWithdrawalDate)      // "1" 고정
            .withdrawalAccountNo(account.getAccountNumber()) // DB의 계좌번호 사용
            .build();

        // 4) 외부 API 호출
        ResponseEnvelope<CreateCreditCardRec> ssafyResp = creditCardService.createCreditCard(
            ssafyReq);
        CreateCreditCardRec rec = ssafyResp.getREC();

        // 5) 우리 DB 업데이트 (암호화 컨버터가 있으면 평문 set → VARBINARY 저장)
        account.setVirtualCard(rec.getCardNo());
        account.setVirtualCardCvc(rec.getCvc());
        accountRepository.save(account);

        // 6) 응답 반환
        return CardIssueResponse.builder()
            .cardNo(rec.getCardNo())
            .cvc(rec.getCvc())
            .build();
    }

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
