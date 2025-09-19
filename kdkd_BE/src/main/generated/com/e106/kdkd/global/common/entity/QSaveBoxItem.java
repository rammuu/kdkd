package com.e106.kdkd.global.common.entity;

import static com.querydsl.core.types.PathMetadataFactory.*;

import com.querydsl.core.types.dsl.*;

import com.querydsl.core.types.PathMetadata;
import javax.annotation.processing.Generated;
import com.querydsl.core.types.Path;
import com.querydsl.core.types.dsl.PathInits;


/**
 * QSaveBoxItem is a Querydsl query type for SaveBoxItem
 */
@Generated("com.querydsl.codegen.DefaultEntitySerializer")
public class QSaveBoxItem extends EntityPathBase<SaveBoxItem> {

    private static final long serialVersionUID = 461020923L;

    private static final PathInits INITS = PathInits.DIRECT2;

    public static final QSaveBoxItem saveBoxItem = new QSaveBoxItem("saveBoxItem");

    public final QSaveBox box;

    public final NumberPath<Long> boxAmount = createNumber("boxAmount", Long.class);

    public final StringPath boxPayName = createString("boxPayName");

    public final DateTimePath<java.time.LocalDateTime> boxTransferDate = createDateTime("boxTransferDate", java.time.LocalDateTime.class);

    public final NumberPath<Long> saveBoxItemSeq = createNumber("saveBoxItemSeq", Long.class);

    public QSaveBoxItem(String variable) {
        this(SaveBoxItem.class, forVariable(variable), INITS);
    }

    public QSaveBoxItem(Path<? extends SaveBoxItem> path) {
        this(path.getType(), path.getMetadata(), PathInits.getFor(path.getMetadata(), INITS));
    }

    public QSaveBoxItem(PathMetadata metadata) {
        this(metadata, PathInits.getFor(metadata, INITS));
    }

    public QSaveBoxItem(PathMetadata metadata, PathInits inits) {
        this(SaveBoxItem.class, metadata, inits);
    }

    public QSaveBoxItem(Class<? extends SaveBoxItem> type, PathMetadata metadata, PathInits inits) {
        super(type, metadata, inits);
        this.box = inits.isInitialized("box") ? new QSaveBox(forProperty("box"), inits.get("box")) : null;
    }

}

