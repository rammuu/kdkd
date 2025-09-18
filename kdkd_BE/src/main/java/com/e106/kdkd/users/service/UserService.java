package com.e106.kdkd.users.service;

import com.e106.kdkd.global.common.entity.User;

public interface UserService {
    User findOrCreateForGoogleAnonymize(String googleSub, String email, String name, boolean emailVerified);
}
