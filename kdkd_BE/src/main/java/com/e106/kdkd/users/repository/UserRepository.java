package com.e106.kdkd.users.repository;

import com.e106.kdkd.global.common.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface UserRepository extends JpaRepository<User, String> {

    User findNameByUserUuid(String userUuid);
}
