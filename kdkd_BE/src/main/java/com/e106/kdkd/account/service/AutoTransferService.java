package com.e106.kdkd.account.service;

import com.e106.kdkd.account.dto.AutoTransferCreateRequest;
import com.e106.kdkd.account.dto.AutoTransferDeleteRequest;
import com.e106.kdkd.account.dto.AutoTransferListResponse;
import com.e106.kdkd.account.dto.AutoTransferUpdateRequest;

public interface AutoTransferService {

    String create(String parentUuid, AutoTransferCreateRequest req);

    AutoTransferListResponse listForParent(String parentUuid);

    void update(String parentUuid, AutoTransferUpdateRequest request);

    void delete(String parentUuid, AutoTransferDeleteRequest request);
}
