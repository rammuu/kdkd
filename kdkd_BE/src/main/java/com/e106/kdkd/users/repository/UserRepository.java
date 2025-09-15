package com.e106.kdkd.users.repository;

import com.e106.kdkd.global.common.entity.User;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface UserRepository extends JpaRepository<User, String> {

    @Override
    Optional<User> findById(String userUuid);
}
