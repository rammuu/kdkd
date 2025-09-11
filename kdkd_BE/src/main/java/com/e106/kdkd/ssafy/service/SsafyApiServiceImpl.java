package com.e106.kdkd.ssafy.service;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.HashMap;
import java.util.Map;

@Service
public class SsafyApiServiceImpl implements SsafyApiService {

    private final RestTemplate restTemplate = new RestTemplate();

    @Value("${SSAFY_API_BASE}")
    private String base;

    @Value("${SSAFY_ISSUE_PATH}")
    private String issuePath;

    @Value("${SSAFY_REISSUE_PATH}")
    private String reIssuePath;

    @Value("${SSAFY_MANAGER_ID}")
    private String managerId;

    @Value("${SSAFY_MEMBER_PATH}")
    private String memberPath;

    @Value("${SSAFY_MEMBER_SEARCH_PATH}")
    private String memberSearchPath;

    @Value("${SSAFY_API_KEY}")
    private String apiKey;

    @Override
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

        return response.getBody();
    }

    @Override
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

        return response.getBody();
    }

    @Override
    public Map<String, Object> enrollMember(String userEmail) {
        String url = base + memberPath;

        Map<String, Object> request = new HashMap<>();
        request.put("apiKey", apiKey);     // 서버에서 env 주입
        request.put("userId", userEmail);  // SSAFY 스펙에서 userId가 이메일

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

        return response.getBody();
    }

    @Override
    public Map<String, Object> searchMember(String userEmail) {
        String url = base + memberSearchPath;

        Map<String, Object> request = new HashMap<>();
        request.put("apiKey", apiKey);
        request.put("userId", userEmail);

        System.out.println("request = " + request);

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

        return response.getBody();
    }
}
