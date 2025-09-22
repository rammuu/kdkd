package com.e106.kdkd.alert.service;

import com.e106.kdkd.alert.dto.response.GetAlertResponse;

public interface AlertService {

    GetAlertResponse getAlerts(String userUuid, int pageNum, int display);

    void deleteAlert(String userUuid, String alertUuid);

    int deleteAllAlert(String userUuid);
}
