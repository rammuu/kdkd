package com.e106.kdkd.global.common.entity;

import static com.querydsl.core.types.PathMetadataFactory.*;

import com.querydsl.core.types.dsl.*;

import com.querydsl.core.types.PathMetadata;
import javax.annotation.processing.Generated;
import com.querydsl.core.types.Path;
import com.querydsl.core.types.dsl.PathInits;


/**
 * QUserCharacter is a Querydsl query type for UserCharacter
 */
@Generated("com.querydsl.codegen.DefaultEntitySerializer")
public class QUserCharacter extends EntityPathBase<UserCharacter> {

    private static final long serialVersionUID = 1421110488L;

    private static final PathInits INITS = PathInits.DIRECT2;

    public static final QUserCharacter userCharacter = new QUserCharacter("userCharacter");

    public final QCharacterList character;

    public final NumberPath<Integer> experience = createNumber("experience", Integer.class);

    public final NumberPath<Integer> level = createNumber("level", Integer.class);

    public final QUser user;

    public final NumberPath<Integer> userCharacterSeq = createNumber("userCharacterSeq", Integer.class);

    public QUserCharacter(String variable) {
        this(UserCharacter.class, forVariable(variable), INITS);
    }

    public QUserCharacter(Path<? extends UserCharacter> path) {
        this(path.getType(), path.getMetadata(), PathInits.getFor(path.getMetadata(), INITS));
    }

    public QUserCharacter(PathMetadata metadata) {
        this(metadata, PathInits.getFor(metadata, INITS));
    }

    public QUserCharacter(PathMetadata metadata, PathInits inits) {
        this(UserCharacter.class, metadata, inits);
    }

    public QUserCharacter(Class<? extends UserCharacter> type, PathMetadata metadata, PathInits inits) {
        super(type, metadata, inits);
        this.character = inits.isInitialized("character") ? new QCharacterList(forProperty("character")) : null;
        this.user = inits.isInitialized("user") ? new QUser(forProperty("user")) : null;
    }

}

