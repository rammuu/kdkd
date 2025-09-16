package com.e106.kdkd.global.temptest.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class RequestTestAccountInfo {

    String accountNumber;
    String virtualCard;
    String virtualCardCvc;
    String userUuid;
    String accountPassord;
}
