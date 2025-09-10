package com.e106.kdkd.s3.repository;

import com.e106.kdkd.global.common.entity.FileMetadata;
import com.e106.kdkd.s3.repository.Custom.CustomFileMetadataRepository;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

public interface FileMetadataRepository extends JpaRepository<FileMetadata, Long>, CustomFileMetadataRepository {

}
