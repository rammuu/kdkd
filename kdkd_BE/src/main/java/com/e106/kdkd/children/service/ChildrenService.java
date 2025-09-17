package com.e106.kdkd.children.service;

import com.e106.kdkd.children.dto.request.AutoDistributionRequest;
import com.e106.kdkd.children.dto.request.BorrowRequest;
import com.e106.kdkd.children.dto.request.ChildrenRegisterRequest;
import com.e106.kdkd.children.dto.response.CharactersResponse;
import com.e106.kdkd.children.dto.response.ChildrenRegisterResponse;
import com.e106.kdkd.children.dto.response.PaymentResponse;
import java.time.LocalDate;

public interface ChildrenService {

    ChildrenRegisterResponse registerChild(String childrenUuid, ChildrenRegisterRequest request);

    void createAutoDistribution(String childrenUuid, AutoDistributionRequest request);

    CharactersResponse getCharacters(String childrenUuid);

    void createBorrow(String childrenUuid, BorrowRequest request);

    PaymentResponse getPayments(String childUuid, LocalDate month, int pageNum,
        int display);
}
