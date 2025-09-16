package com.e106.kdkd.account.repository.custom;

import com.e106.kdkd.global.common.entity.AccountItem;
import com.e106.kdkd.global.common.entity.QAccountItem;
import com.querydsl.jpa.impl.JPAQueryFactory;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Repository;

@Repository
@RequiredArgsConstructor
public class CustomAccountItemRepositoryImpl implements CustomAccountItemRepository {

    private final JPAQueryFactory queryFactory;

    private final QAccountItem accountItem = QAccountItem.accountItem;

    @Override
    public List<AccountItem> findAllByAccountSeqAndDate(Long accountSeq, LocalDate date) {
        // 해당 날짜의 시작과 끝 시간
        LocalDateTime startOfDay = date.atStartOfDay();           // 00:00:00
        LocalDateTime endOfDay = date.atTime(LocalTime.MAX);      // 23:59:59.999999999

        return queryFactory
            .selectFrom(accountItem)
            .where(
                accountItem.account.accountSeq.eq(accountSeq),
                accountItem.transactedAt.between(startOfDay, endOfDay)
            )
            .orderBy(
                accountItem.transactedAt.desc(),     // 최신순
                accountItem.accountItemSeq.desc()    // 동시각일 때 안정적 정렬(선택)
            )
            .fetch();
    }
}
