package com.e106.kdkd.fcm.dto.request;

import com.e106.kdkd.fcm.entity.UserDeviceToken;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public record RegisterTokenRequest(
    @NotBlank String token,
    @NotNull UserDeviceToken.Platform platform
) {}