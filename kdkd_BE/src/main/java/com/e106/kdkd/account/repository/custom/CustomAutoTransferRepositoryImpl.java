package com.e106.kdkd.account.repository.custom;

import com.e106.kdkd.global.common.entity.AutoTransfer;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.time.LocalTime;
import java.util.List;
import org.springframework.stereotype.Repository;

@Repository
public class CustomAutoTransferRepositoryImpl implements CustomAutoTransferRepository {

    @PersistenceContext
    private EntityManager em;

    @Override
    public boolean existsSameSchedule(String relationUuid, int transferDay,
        LocalTime transferTime) {
        Long cnt = em.createQuery(
                "select count(a) from AutoTransfer a " +
                    "where a.relation.relationUuid = :relationUuid " +
                    "and a.transferDay = :day and a.transferTime = :time", Long.class)
            .setParameter("relationUuid", relationUuid)
            .setParameter("day", transferDay)
            .setParameter("time", transferTime)
            .getSingleResult();
        return cnt != null && cnt > 0;
    }

    @Override
    public List<AutoTransfer> findAllByRelationUuidOrderByTime(String relationUuid) {
        return em.createQuery(
                "select a from AutoTransfer a " +
                    "where a.relation.relationUuid = :relationUuid " +
                    "order by a.transferDay asc, a.transferTime asc", AutoTransfer.class)
            .setParameter("relationUuid", relationUuid)
            .getResultList();
    }
}
