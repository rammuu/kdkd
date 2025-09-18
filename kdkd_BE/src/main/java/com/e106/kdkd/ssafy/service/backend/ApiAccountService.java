package com.e106.kdkd.ssafy.service.backend;

import com.e106.kdkd.ssafy.dto.DemandDepositAccountBalance;

public interface ApiAccountService {

    DemandDepositAccountBalance inquireDemandDepositAccountBalance(String userKety,
        String accountNo);


}
