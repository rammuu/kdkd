package com.e106.kdkd.global.common.entity;

import static com.querydsl.core.types.PathMetadataFactory.*;

import com.querydsl.core.types.dsl.*;

import com.querydsl.core.types.PathMetadata;
import javax.annotation.processing.Generated;
import com.querydsl.core.types.Path;


/**
 * QFileMetadata is a Querydsl query type for FileMetadata
 */
@Generated("com.querydsl.codegen.DefaultEntitySerializer")
public class QFileMetadata extends EntityPathBase<FileMetadata> {

    private static final long serialVersionUID = 1816207441L;

    public static final QFileMetadata fileMetadata = new QFileMetadata("fileMetadata");

    public final DateTimePath<java.time.LocalDateTime> createdAt = createDateTime("createdAt", java.time.LocalDateTime.class);

    public final EnumPath<com.e106.kdkd.global.common.enums.FileCategory> fileCategory = createEnum("fileCategory", com.e106.kdkd.global.common.enums.FileCategory.class);

    public final StringPath fileExtension = createString("fileExtension");

    public final NumberPath<Long> fileId = createNumber("fileId", Long.class);

    public final StringPath fileName = createString("fileName");

    public final EnumPath<com.e106.kdkd.global.common.enums.RelatedType> relatedType = createEnum("relatedType", com.e106.kdkd.global.common.enums.RelatedType.class);

    public final StringPath relatedUuid = createString("relatedUuid");

    public final NumberPath<Integer> sequence = createNumber("sequence", Integer.class);

    public QFileMetadata(String variable) {
        super(FileMetadata.class, forVariable(variable));
    }

    public QFileMetadata(Path<? extends FileMetadata> path) {
        super(path.getType(), path.getMetadata());
    }

    public QFileMetadata(PathMetadata metadata) {
        super(FileMetadata.class, metadata);
    }

}

