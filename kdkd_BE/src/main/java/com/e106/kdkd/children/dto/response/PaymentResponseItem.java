package com.e106.kdkd.children.dto.response;

import java.time.LocalDate;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class PaymentResponseItem {

    String paymentUuid;
    String storeName;
    int Price;
    LocalDate createdAt;
}
