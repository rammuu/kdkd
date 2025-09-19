package com.e106.kdkd.account.service;

import com.e106.kdkd.account.dto.AutoTransferCreateRequest;

public interface AutoTransferService {

    String create(String parentUuid, AutoTransferCreateRequest req);
}
