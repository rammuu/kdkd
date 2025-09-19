package com.e106.kdkd.global.common.entity;

import static com.querydsl.core.types.PathMetadataFactory.*;

import com.querydsl.core.types.dsl.*;

import com.querydsl.core.types.PathMetadata;
import javax.annotation.processing.Generated;
import com.querydsl.core.types.Path;
import com.querydsl.core.types.dsl.PathInits;


/**
 * QLoan is a Querydsl query type for Loan
 */
@Generated("com.querydsl.codegen.DefaultEntitySerializer")
public class QLoan extends EntityPathBase<Loan> {

    private static final long serialVersionUID = 1455829622L;

    private static final PathInits INITS = PathInits.DIRECT2;

    public static final QLoan loan = new QLoan("loan");

    public final DateTimePath<java.time.LocalDateTime> createdAt = createDateTime("createdAt", java.time.LocalDateTime.class);

    public final NumberPath<Long> loanAmount = createNumber("loanAmount", Long.class);

    public final StringPath loanContent = createString("loanContent");

    public final DateTimePath<java.time.LocalDateTime> loanDate = createDateTime("loanDate", java.time.LocalDateTime.class);

    public final DateTimePath<java.time.LocalDateTime> loanDue = createDateTime("loanDue", java.time.LocalDateTime.class);

    public final BooleanPath loaned = createBoolean("loaned");

    public final NumberPath<Long> loanRepayment = createNumber("loanRepayment", Long.class);

    public final StringPath loanUuid = createString("loanUuid");

    public final QParentRelation relation;

    public final DateTimePath<java.time.LocalDateTime> updatedAt = createDateTime("updatedAt", java.time.LocalDateTime.class);

    public QLoan(String variable) {
        this(Loan.class, forVariable(variable), INITS);
    }

    public QLoan(Path<? extends Loan> path) {
        this(path.getType(), path.getMetadata(), PathInits.getFor(path.getMetadata(), INITS));
    }

    public QLoan(PathMetadata metadata) {
        this(metadata, PathInits.getFor(metadata, INITS));
    }

    public QLoan(PathMetadata metadata, PathInits inits) {
        this(Loan.class, metadata, inits);
    }

    public QLoan(Class<? extends Loan> type, PathMetadata metadata, PathInits inits) {
        super(type, metadata, inits);
        this.relation = inits.isInitialized("relation") ? new QParentRelation(forProperty("relation"), inits.get("relation")) : null;
    }

}

