package com.e106.kdkd.global.common.entity;

import static com.querydsl.core.types.PathMetadataFactory.*;

import com.querydsl.core.types.dsl.*;

import com.querydsl.core.types.PathMetadata;
import javax.annotation.processing.Generated;
import com.querydsl.core.types.Path;
import com.querydsl.core.types.dsl.PathInits;


/**
 * QParentRelation is a Querydsl query type for ParentRelation
 */
@Generated("com.querydsl.codegen.DefaultEntitySerializer")
public class QParentRelation extends EntityPathBase<ParentRelation> {

    private static final long serialVersionUID = 805821132L;

    private static final PathInits INITS = PathInits.DIRECT2;

    public static final QParentRelation parentRelation = new QParentRelation("parentRelation");

    public final QUser child;

    public final DateTimePath<java.time.LocalDateTime> createdAt = createDateTime("createdAt", java.time.LocalDateTime.class);

    public final QUser parent;

    public final StringPath relationUuid = createString("relationUuid");

    public QParentRelation(String variable) {
        this(ParentRelation.class, forVariable(variable), INITS);
    }

    public QParentRelation(Path<? extends ParentRelation> path) {
        this(path.getType(), path.getMetadata(), PathInits.getFor(path.getMetadata(), INITS));
    }

    public QParentRelation(PathMetadata metadata) {
        this(metadata, PathInits.getFor(metadata, INITS));
    }

    public QParentRelation(PathMetadata metadata, PathInits inits) {
        this(ParentRelation.class, metadata, inits);
    }

    public QParentRelation(Class<? extends ParentRelation> type, PathMetadata metadata, PathInits inits) {
        super(type, metadata, inits);
        this.child = inits.isInitialized("child") ? new QUser(forProperty("child")) : null;
        this.parent = inits.isInitialized("parent") ? new QUser(forProperty("parent")) : null;
    }

}

