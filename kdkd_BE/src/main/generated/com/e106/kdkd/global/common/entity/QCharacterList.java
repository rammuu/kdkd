package com.e106.kdkd.global.common.entity;

import static com.querydsl.core.types.PathMetadataFactory.*;

import com.querydsl.core.types.dsl.*;

import com.querydsl.core.types.PathMetadata;
import javax.annotation.processing.Generated;
import com.querydsl.core.types.Path;


/**
 * QCharacterList is a Querydsl query type for CharacterList
 */
@Generated("com.querydsl.codegen.DefaultEntitySerializer")
public class QCharacterList extends EntityPathBase<CharacterList> {

    private static final long serialVersionUID = 397708449L;

    public static final QCharacterList characterList = new QCharacterList("characterList");

    public final StringPath characterName = createString("characterName");

    public final NumberPath<Long> characterSeq = createNumber("characterSeq", Long.class);

    public QCharacterList(String variable) {
        super(CharacterList.class, forVariable(variable));
    }

    public QCharacterList(Path<? extends CharacterList> path) {
        super(path.getType(), path.getMetadata());
    }

    public QCharacterList(PathMetadata metadata) {
        super(CharacterList.class, metadata);
    }

}

