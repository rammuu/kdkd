package com.e106.kdkd.global.temptest.service;

import com.e106.kdkd.global.common.entity.Account;
import com.e106.kdkd.global.common.entity.User;
import com.e106.kdkd.global.temptest.dto.RequestTestAccountInfo;
import com.e106.kdkd.global.temptest.dto.RequestTestUserInfo;

public interface TempTestService {

    User createTempTestUser(RequestTestUserInfo requestTestUserInfo);

    Account registerTempTestAccount(RequestTestAccountInfo requestTestAccountInfo);

}
