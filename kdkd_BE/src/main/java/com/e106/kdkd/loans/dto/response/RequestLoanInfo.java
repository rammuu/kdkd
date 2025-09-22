package com.e106.kdkd.loans.dto.response;

import java.time.LocalDate;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class RequestLoanInfo {

    Long loanAmount;
    LocalDate lonaDue;
    Integer loanInterest;
    String loanContent;
}
