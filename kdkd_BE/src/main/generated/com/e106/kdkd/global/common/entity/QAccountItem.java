package com.e106.kdkd.global.common.entity;

import static com.querydsl.core.types.PathMetadataFactory.*;

import com.querydsl.core.types.dsl.*;

import com.querydsl.core.types.PathMetadata;
import javax.annotation.processing.Generated;
import com.querydsl.core.types.Path;
import com.querydsl.core.types.dsl.PathInits;


/**
 * QAccountItem is a Querydsl query type for AccountItem
 */
@Generated("com.querydsl.codegen.DefaultEntitySerializer")
public class QAccountItem extends EntityPathBase<AccountItem> {

    private static final long serialVersionUID = 564202138L;

    private static final PathInits INITS = PathInits.DIRECT2;

    public static final QAccountItem accountItem = new QAccountItem("accountItem");

    public final QAccount account;

    public final NumberPath<Long> accountItemSeq = createNumber("accountItemSeq", Long.class);

    public final StringPath categoryId = createString("categoryId");

    public final StringPath categoryName = createString("categoryName");

    public final NumberPath<Double> latitude = createNumber("latitude", Double.class);

    public final NumberPath<Double> longitude = createNumber("longitude", Double.class);

    public final NumberPath<Long> merchantId = createNumber("merchantId", Long.class);

    public final StringPath merchantName = createString("merchantName");

    public final NumberPath<Long> paymentBalance = createNumber("paymentBalance", Long.class);

    public final DateTimePath<java.time.LocalDateTime> transactedAt = createDateTime("transactedAt", java.time.LocalDateTime.class);

    public final NumberPath<Long> transactionUniqueNo = createNumber("transactionUniqueNo", Long.class);

    public QAccountItem(String variable) {
        this(AccountItem.class, forVariable(variable), INITS);
    }

    public QAccountItem(Path<? extends AccountItem> path) {
        this(path.getType(), path.getMetadata(), PathInits.getFor(path.getMetadata(), INITS));
    }

    public QAccountItem(PathMetadata metadata) {
        this(metadata, PathInits.getFor(metadata, INITS));
    }

    public QAccountItem(PathMetadata metadata, PathInits inits) {
        this(AccountItem.class, metadata, inits);
    }

    public QAccountItem(Class<? extends AccountItem> type, PathMetadata metadata, PathInits inits) {
        super(type, metadata, inits);
        this.account = inits.isInitialized("account") ? new QAccount(forProperty("account"), inits.get("account")) : null;
    }

}

