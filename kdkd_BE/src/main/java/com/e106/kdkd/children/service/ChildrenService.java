package com.e106.kdkd.children.service;

import com.e106.kdkd.children.dto.request.AutoDistributionRequest;

public interface ChildrenService {

    String registerChild(String registerCode);

    void setupAutoDistribution(String childrenUuid, AutoDistributionRequest request);
}
