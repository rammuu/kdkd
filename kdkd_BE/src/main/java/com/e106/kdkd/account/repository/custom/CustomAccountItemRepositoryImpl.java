package com.e106.kdkd.account.repository.custom;

import com.e106.kdkd.children.dto.response.PaymentResponseItem;
import com.e106.kdkd.global.common.entity.AccountItem;
import com.e106.kdkd.global.common.entity.QAccountItem;
import com.querydsl.core.types.Projections;
import com.querydsl.core.types.dsl.Wildcard;
import com.querydsl.jpa.impl.JPAQueryFactory;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.temporal.TemporalAdjusters;
import java.util.List;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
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

    @Override
    public Page<PaymentResponseItem> findAllByAccountSeqAndMonth(Long accountSeq, LocalDate month,
        Pageable pageable) {
        LocalDateTime start = month.withDayOfMonth(1).atStartOfDay();
        LocalDateTime end = month.with(TemporalAdjusters.lastDayOfMonth()).atTime(LocalTime.MAX);

        Long total = queryFactory
            .select(Wildcard.count)
            .from(accountItem)
            .where(
                accountItem.account.accountSeq.eq(accountSeq),
                accountItem.transactedAt.between(start, end)
            )
            .fetchOne();

        // DTO로 프로젝션
        var content = queryFactory
            .select(Projections.constructor(
                PaymentResponseItem.class,
                accountItem.accountItemSeq,
                accountItem.merchantName,
                accountItem.paymentBalance.intValue(),
                accountItem.transactedAt
            ))
            .from(accountItem)
            .where(
                accountItem.account.accountSeq.eq(accountSeq),
                accountItem.transactedAt.between(start, end)
            )
            .orderBy(
                accountItem.transactedAt.desc(),
                accountItem.accountItemSeq.desc()
            )
            .offset(pageable.getOffset())
            .limit(pageable.getPageSize())
            .fetch();

        return new PageImpl<>(content, pageable, total == null ? 0L : total);
    }
}
