package com.e106.kdkd.ssafy.dto;

import lombok.Data;

@Data
public class SsafyMemberResponse {
    private String userId;
    private String userName;
    private String institutionCode;
    private String userKey;
    private String created;
    private String modified;
}
