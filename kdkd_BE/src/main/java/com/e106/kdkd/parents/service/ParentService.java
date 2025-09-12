package com.e106.kdkd.parents.service;

import com.e106.kdkd.parents.dto.response.ChildAccount;
import com.e106.kdkd.parents.dto.response.ChildPayment;
import com.e106.kdkd.parents.dto.response.ChildPaymentDetail;
import java.util.List;

public interface ParentService {

    void registerChild(String parentUuid, String childUuid);

    List<ChildAccount> queryChildAccounts(String childUuid);

    List<ChildPayment> queryChildPayments(String childUuid);

//    void isLinked(String parentUuid, String childUuid);

    ChildPaymentDetail queryChildPaymentDetail(String childUuid, String payUuid);

    void checkRelation(String parentUuid, String childUuid);


}
