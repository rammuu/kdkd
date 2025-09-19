package com.e106.kdkd.global.common.entity;

import static com.querydsl.core.types.PathMetadataFactory.*;

import com.querydsl.core.types.dsl.*;

import com.querydsl.core.types.PathMetadata;
import javax.annotation.processing.Generated;
import com.querydsl.core.types.Path;
import com.querydsl.core.types.dsl.PathInits;


/**
 * QSaveBox is a Querydsl query type for SaveBox
 */
@Generated("com.querydsl.codegen.DefaultEntitySerializer")
public class QSaveBox extends EntityPathBase<SaveBox> {

    private static final long serialVersionUID = 1576457160L;

    private static final PathInits INITS = PathInits.DIRECT2;

    public static final QSaveBox saveBox = new QSaveBox("saveBox");

    public final StringPath boxName = createString("boxName");

    public final StringPath boxUuid = createString("boxUuid");

    public final QUser children;

    public final DateTimePath<java.time.LocalDateTime> createdAt = createDateTime("createdAt", java.time.LocalDateTime.class);

    public final NumberPath<Long> remain = createNumber("remain", Long.class);

    public final NumberPath<Long> saving = createNumber("saving", Long.class);

    public final EnumPath<com.e106.kdkd.global.common.enums.BoxStatus> status = createEnum("status", com.e106.kdkd.global.common.enums.BoxStatus.class);

    public final NumberPath<Long> target = createNumber("target", Long.class);

    public final DateTimePath<java.time.LocalDateTime> updatedAt = createDateTime("updatedAt", java.time.LocalDateTime.class);

    public QSaveBox(String variable) {
        this(SaveBox.class, forVariable(variable), INITS);
    }

    public QSaveBox(Path<? extends SaveBox> path) {
        this(path.getType(), path.getMetadata(), PathInits.getFor(path.getMetadata(), INITS));
    }

    public QSaveBox(PathMetadata metadata) {
        this(metadata, PathInits.getFor(metadata, INITS));
    }

    public QSaveBox(PathMetadata metadata, PathInits inits) {
        this(SaveBox.class, metadata, inits);
    }

    public QSaveBox(Class<? extends SaveBox> type, PathMetadata metadata, PathInits inits) {
        super(type, metadata, inits);
        this.children = inits.isInitialized("children") ? new QUser(forProperty("children")) : null;
    }

}

