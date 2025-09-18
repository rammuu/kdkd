package com.e106.kdkd.ssafy.service;

import com.e106.kdkd.ssafy.dto.CardIssuerCodeItem;
import com.e106.kdkd.ssafy.dto.RequestEnvelope;
import com.e106.kdkd.ssafy.dto.RequestHeader;
import com.e106.kdkd.ssafy.dto.ResponseEnvelope;
import com.e106.kdkd.ssafy.util.HeaderFactory;
import java.util.List;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.stereotype.Service;
import org.springframework.web.reactive.function.client.WebClient;

@Service
@RequiredArgsConstructor
public class CreditCardCodeServiceImpl implements CreditCardCodeService {

    private final WebClient webClient;

    @Value("${SSAFY_API_BASE}")
    private String base;

    @Value("${SSAFY_API_KEY}")
    private String apiKey;

    @Value("${SSAFY_API_PATH_CARD_ISSUER_CODES}")
    private String pathCardIssuerCodes;

    @Override
    public ResponseEnvelope<List<CardIssuerCodeItem>> inquireCardIssuerCodesList() {
        final String apiName = "inquireCardIssuerCodesList";

        // 공통 Header (userKey 없음)
        RequestHeader header = HeaderFactory.of(apiName, apiKey);

        // 요청 바디: { "Header": { ... } }
        RequestEnvelope<Void> payload = new RequestEnvelope<>(header, null);

        return webClient.post()
            .uri(base + pathCardIssuerCodes)
            .bodyValue(payload)
            .retrieve()
            .bodyToMono(
                new ParameterizedTypeReference<ResponseEnvelope<List<CardIssuerCodeItem>>>() {
                })
            .block();
    }
}
