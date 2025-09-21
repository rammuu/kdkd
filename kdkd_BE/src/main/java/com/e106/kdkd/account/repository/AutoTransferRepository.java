package com.e106.kdkd.account.repository;

import com.e106.kdkd.account.repository.custom.CustomAutoTransferRepository;
import com.e106.kdkd.global.common.entity.AutoTransfer;
import java.time.LocalTime;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AutoTransferRepository extends JpaRepository<AutoTransfer, String>, CustomAutoTransferRepository {

    Optional<AutoTransfer> findByRelation_RelationUuidAndTransferDayAndTransferTime(
        String relationUuid, Integer transferDay, LocalTime transferTime);

    Optional<AutoTransfer> findByRelation_RelationUuid(String relationUuid);
}
