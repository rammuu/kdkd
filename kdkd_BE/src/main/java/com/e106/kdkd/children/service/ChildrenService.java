package com.e106.kdkd.children.service;

import com.e106.kdkd.children.dto.request.AutoDistributionRequest;
import com.e106.kdkd.children.dto.response.ChildrenRegisterResponse;

public interface ChildrenService {

    ChildrenRegisterResponse registerChild(String registerCode);

    void setupAutoDistribution(String childrenUuid, AutoDistributionRequest request);
}
