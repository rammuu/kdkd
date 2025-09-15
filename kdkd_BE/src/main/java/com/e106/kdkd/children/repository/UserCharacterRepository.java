package com.e106.kdkd.children.repository;

import com.e106.kdkd.global.common.entity.UserCharacter;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface UserCharacterRepository extends JpaRepository<UserCharacter, String> {

    @Override
    Optional<UserCharacter> findById(String userUuid);
}
