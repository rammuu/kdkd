package com.e106.kdkd.accounts.service;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.HashMap;
import java.util.Map;

@Service
public class SsafyApiService {

    private final RestTemplate restTemplate = new RestTemplate();

    @Value("${SSAFY_API_BASE}")
    private String base;

    @Value("${SSAFY_ISSUE_PATH}")
    private String issuePath;

    @Value("${SSAFY_REISSUE_PATH}")
    private String reIssuePath;

    @Value("${SSAFY_MANAGER_ID}")
    private String managerId;

    // 최초 발급
    public Map<String, Object> issueApiKey() {
        String url = base + issuePath;

        Map<String, Object> request = new HashMap<>();
        request.put("managerId", managerId);

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.setAccept(java.util.List.of(MediaType.APPLICATION_JSON));

        HttpEntity<Map<String, Object>> entity = new HttpEntity<>(request, headers);

        ResponseEntity<Map> response = restTemplate.exchange(
                url,
                HttpMethod.POST,
                entity,
                Map.class
        );

        return response.getBody(); // SSAFY 응답 그대로 리턴
    }

    // 재발급
    public Map<String, Object> reIssueApiKey() {
        String url = base + reIssuePath;

        Map<String, Object> request = new HashMap<>();
        request.put("managerId", managerId);

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.setAccept(java.util.List.of(MediaType.APPLICATION_JSON));

        HttpEntity<Map<String, Object>> entity = new HttpEntity<>(request, headers);

        ResponseEntity<Map> response = restTemplate.exchange(
                url,
                HttpMethod.POST,
                entity,
                Map.class
        );

        return response.getBody(); // SSAFY 응답 그대로 리턴
    }
}
