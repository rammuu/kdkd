package com.e106.kdkd.global.repository;

import com.e106.kdkd.global.common.entity.FileMetadata;
import com.e106.kdkd.global.common.enums.RelatedType;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface FileMetadataRepository extends JpaRepository<FileMetadata, Long> {

    Optional<FileMetadata> findByRelatedTypeAndRelatedUuid(RelatedType relatedType,
        String relatedUuid);
}
