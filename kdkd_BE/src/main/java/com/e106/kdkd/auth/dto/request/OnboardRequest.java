package com.e106.kdkd.auth.dto.request;

import com.e106.kdkd.global.common.enums.Role;
import java.time.LocalDate;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class OnboardRequest {

    private String signupToken;   // TempSignupService가 발급한 token (client가 보관)

    private Role role;

    private String name;

    private LocalDate birthdate;
}