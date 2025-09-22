package com.e106.kdkd.alert.service;

import com.e106.kdkd.alert.dto.response.GetAlertResponse;
import com.e106.kdkd.alert.dto.response.GetAlertResponseItem;
import com.e106.kdkd.alert.repository.AlertRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Slf4j
public class AlertServiceImpl implements AlertService {

    private final AlertRepository alertRepository;

    @Override
    public GetAlertResponse getAlerts(String userUuid, int pageNum, int display) {
        Pageable pageable = PageRequest.of(pageNum, display);

        Page<GetAlertResponseItem> page = alertRepository.findAllByUserUuid(userUuid, pageable);

        return GetAlertResponse.builder()
            .totalPages(page.getTotalPages())
            .alerts(page.getContent())
            .build();
    }

    @Transactional
    @Override
    public void deleteAlert(String userUuid, String alertUuid) {
        alertRepository.deleteAlertByUuidAndReceiver(alertUuid, userUuid);
    }

    @Transactional
    @Override
    public int deleteAllAlert(String userUuid) {
        return alertRepository.deleteAlertsByReceiver_UserUuid(userUuid);
    }
}
