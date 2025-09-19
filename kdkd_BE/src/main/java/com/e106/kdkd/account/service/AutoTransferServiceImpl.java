package com.e106.kdkd.account.service;

import com.e106.kdkd.account.dto.AutoTransferCreateRequest;
import com.e106.kdkd.account.repository.AccountParentRelationRepository;
import com.e106.kdkd.account.repository.AutoTransferRepository;
import com.e106.kdkd.global.common.entity.AutoTransfer;
import com.e106.kdkd.global.common.entity.ParentRelation;
import jakarta.transaction.Transactional;
import java.time.LocalTime;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AutoTransferServiceImpl implements AutoTransferService {

    private final AutoTransferRepository autoTransferRepository;
    private final AccountParentRelationRepository parentRelationRepository;

    @Transactional
    @Override
    public String create(String parentUuid, AutoTransferCreateRequest req) {
        if (req.getDate() < 1 || req.getDate() > 31) {
            throw new IllegalArgumentException("date는 1~31이어야 합니다.");
        }
        LocalTime time = LocalTime.parse(req.getHour()); // "HH:mm:ss"

        ParentRelation relation = parentRelationRepository
            .findByParent_UserUuidAndChild_UserUuid(parentUuid, req.getChildUuid())
            .orElseThrow(() -> new IllegalArgumentException("parent-child 관계가 없습니다."));

        // 커스텀 레포로 중복 체크 (DB 유니크와 이중 안전)
        if (autoTransferRepository.existsSameSchedule(relation.getRelationUuid(), req.getDate(),
            time)) {
            throw new IllegalStateException("이미 같은 시간대 규칙이 존재합니다.");
        }

        AutoTransfer at = AutoTransfer.builder()
            .autoTransferUuid(UUID.randomUUID().toString())
            .relation(relation)
            .transferDay(req.getDate())
            .transferTime(time)
            .amount(req.getAmount() == null ? 0L : req.getAmount())
            .build();

        autoTransferRepository.save(at);
        return at.getAutoTransferUuid();
    }
}
