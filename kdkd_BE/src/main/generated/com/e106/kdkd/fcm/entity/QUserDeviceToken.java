package com.e106.kdkd.fcm.entity;

import static com.querydsl.core.types.PathMetadataFactory.*;

import com.querydsl.core.types.dsl.*;

import com.querydsl.core.types.PathMetadata;
import javax.annotation.processing.Generated;
import com.querydsl.core.types.Path;


/**
 * QUserDeviceToken is a Querydsl query type for UserDeviceToken
 */
@Generated("com.querydsl.codegen.DefaultEntitySerializer")
public class QUserDeviceToken extends EntityPathBase<UserDeviceToken> {

    private static final long serialVersionUID = 1485033848L;

    public static final QUserDeviceToken userDeviceToken = new QUserDeviceToken("userDeviceToken");

    public final DateTimePath<java.time.LocalDateTime> createdAt = createDateTime("createdAt", java.time.LocalDateTime.class);

    public final NumberPath<Long> id = createNumber("id", Long.class);

    public final StringPath token = createString("token");

    public final DateTimePath<java.time.LocalDateTime> updatedAt = createDateTime("updatedAt", java.time.LocalDateTime.class);

    public final StringPath userUuid = createString("userUuid");

    public QUserDeviceToken(String variable) {
        super(UserDeviceToken.class, forVariable(variable));
    }

    public QUserDeviceToken(Path<? extends UserDeviceToken> path) {
        super(path.getType(), path.getMetadata());
    }

    public QUserDeviceToken(PathMetadata metadata) {
        super(UserDeviceToken.class, metadata);
    }

}

