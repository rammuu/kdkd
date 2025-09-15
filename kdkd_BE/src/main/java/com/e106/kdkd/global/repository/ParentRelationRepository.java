package com.e106.kdkd.global.repository;

import com.e106.kdkd.global.common.entity.ParentRelation;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ParentRelationRepository extends JpaRepository<ParentRelation, String> {

    Optional<ParentRelation> findByChildrenUuid(String childrenUuid);
}
