package com.e106.kdkd.children.repository;

import com.e106.kdkd.global.common.entity.CharacterList;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CharacterListRepository extends JpaRepository<CharacterList, Integer> {

    @Override
    Optional<CharacterList> findById(Integer characterId);
}
