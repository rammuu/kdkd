package com.e106.kdkd.parents.service;

import com.e106.kdkd.account.repository.AccountItemRepository;
import com.e106.kdkd.account.repository.AccountRepository;
import com.e106.kdkd.global.common.entity.ParentRelation;
import com.e106.kdkd.global.common.entity.User;
import com.e106.kdkd.global.exception.EntityAlreadyExistsException;
import com.e106.kdkd.global.exception.UserNotFoundException;
import com.e106.kdkd.parents.dto.response.ChildAccount;
import com.e106.kdkd.parents.dto.response.ChildPayment;
import com.e106.kdkd.parents.dto.response.ChildPaymentDetail;
import com.e106.kdkd.parents.exception.RelationNotFoundException;
import com.e106.kdkd.parents.repository.ParentRelationRepository;
import com.e106.kdkd.users.repository.UserRepository;
import jakarta.persistence.NonUniqueResultException;
import java.util.List;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Slf4j
public class ParentServiceImpl implements ParentService {

    private final ParentRelationRepository parentRelationRepository;
    private final UserRepository userRepository;
    private final AccountRepository accountRepository;
    private final AccountItemRepository accountItemRepository;

    @Transactional
    @Override
    public void registerChild(String parentUuid, String childUuid) {
        log.debug("부모와 자식 uuid 비교");
        if (parentUuid.equals(childUuid)) {
            throw new IllegalArgumentException("부모와 자녀가 동일할 수 없습니다.");
        }

        log.debug("이미 존재하는 관계인지 확인");
        if (parentRelationRepository
            .existsByParent_UserUuidAndChild_UserUuid(parentUuid, childUuid)) {
            throw new EntityAlreadyExistsException("이미 존재하는 부모 자녀 관계입니다."); // 409
        }

        log.debug("부모와 자식 객체 로드");
        User parent = userRepository.findById(parentUuid)
            .orElseThrow(() -> new UserNotFoundException(parentUuid));
        User child = userRepository.findById(childUuid)
            .orElseThrow(() -> new UserNotFoundException(childUuid));

        log.debug("ParentRelation Entitiy 생성");
        ParentRelation relation = ParentRelation.builder()
            .relationUuid(UUID.randomUUID().toString()) // @GeneratedValue 없으니 직접 생성
            .parent(parent)
            .child(child)
            .build();

        log.debug("생성한 Entity db 저장");
        parentRelationRepository.save(relation);
    }

    @Override
    public List<ChildAccount> queryChildAccounts(String childUuid) {

        return null;
    }

    @Override
    public List<ChildPayment> queryChildPayments(String childUuid) {
        return null;
    }

//    @Override
//    public void isLinked(String parentUuid, String childUuid) {
//        if (!parentRelationRepository.existsByParent_UserUuidAndChild_UserUuid(parentUuid,
//            childUuid)) {
//            throw new ParentNotRelatedChildException("해당 자녀에 대한 접근 권한이 없는 부모입니다.");
//        }
//    }

    @Override
    public ChildPaymentDetail queryChildPaymentDetail(String childUuid, String payUuid) {
        return null;
    }

    @Override
    public void checkRelation(String parentUuid, String childUuid) {
        Long count = parentRelationRepository.countByParent_UserUuidAndChild_UserUuid(parentUuid,
            childUuid);
        if (count == 0) {
            throw new RelationNotFoundException("연관되지 않은 자녀와 부오 입니다.");
        } else if (count > 1) {
            throw new NonUniqueResultException("쿼리 결과가 유니크해야 하지만 여러 건이 반환되었습니다");
        }

    }
}
