package com.e106.kdkd.ssafy.service;

import com.e106.kdkd.ssafy.dto.*;
import com.e106.kdkd.ssafy.util.BankApiException;   // ✅ 이거 import 꼭!
import com.e106.kdkd.ssafy.util.HeaderFactory;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.web.reactive.function.client.WebClient;
import reactor.core.publisher.Mono;

@Slf4j
@Service
@RequiredArgsConstructor
public class BankServiceImpl implements BankService {

    private final WebClient bankWebClient;
    private final ObjectMapper objectMapper;

    @Value("${SSAFY_API_BASE}")
    private String baseUrl;

    @Value("${BANK_API_CREATE_DEMAND_DEPOSIT_PATH}")
    private String createPath;

    @Value("${SSAFY_API_KEY}")
    private String apiKey;

    @Value("${SSAFY_USER_KEY}")
    private String userKey;

    @Value("${SSAFY_DEMAND_DEPOSIT_CREATE_PATH}")
    private String createDepositPath;

    @Override
    public ResponseEnvelope<CreateDemandDepositAccountRec> createDemandDepositAccount(String accountTypeUniqueNo) {
        // 1) Header
        RequestHeader header = HeaderFactory.of("createDemandDepositAccount", apiKey, userKey);

        // 2) Body
        CreateDemandDepositAccountBody body = new CreateDemandDepositAccountBody();
        body.setAccountTypeUniqueNo(accountTypeUniqueNo);

        // 3) 평탄화 JSON
        ObjectNode root = objectMapper.createObjectNode();
        root.set("Header", objectMapper.valueToTree(header));
        root.setAll((ObjectNode) objectMapper.valueToTree(body));

        try {
            String reqJson = objectMapper.writerWithDefaultPrettyPrinter().writeValueAsString(root);
            log.info("[BankAPI][createDemandDepositAccount] request JSON = \n{}", reqJson);

            String raw = bankWebClient.post()
                    .uri(baseUrl + createPath)
                    .contentType(MediaType.APPLICATION_JSON)
                    .accept(MediaType.APPLICATION_JSON)
                    .bodyValue(root)
                    .retrieve()
                    .onStatus(status -> status.isError(), clientResponse ->
                            clientResponse.bodyToMono(String.class).flatMap(errorBody -> {
                                log.error("[BankAPI][createDemandDepositAccount] error body = \n{}", errorBody);
                                try {
                                    // 서버가 주는 에러도 Envelope 구조라면 파싱
                                    ResponseEnvelope<?> errorResp = objectMapper.readValue(
                                            errorBody,
                                            objectMapper.getTypeFactory()
                                                    .constructParametricType(ResponseEnvelope.class, Object.class)
                                    );
                                    return Mono.error(new BankApiException(errorResp));
                                } catch (Exception parseEx) {
                                    // 혹시 에러 포맷이 달라도 raw를 싣고 던짐
                                    return Mono.error(new RuntimeException("Bank API error, raw=" + errorBody, parseEx));
                                }
                            })
                    )
                    // 성공/실패 공통으로 우선 문자열로 받고 로깅 가능
                    .bodyToMono(String.class)
                    .block();

            log.info("[BankAPI][createDemandDepositAccount] raw response = \n{}", raw);

            // 성공 케이스 파싱
            ResponseEnvelope<CreateDemandDepositAccountRec> resp =
                    objectMapper.readValue(
                            raw,
                            objectMapper.getTypeFactory()
                                    .constructParametricType(ResponseEnvelope.class, CreateDemandDepositAccountRec.class)
                    );

            log.info("[BankAPI][createDemandDepositAccount] parsed response = {}", resp);
            return resp;

        } catch (Exception e) {
            log.error("[BankAPI][createDemandDepositAccount] error", e);
            throw new RuntimeException("Bank API call failed", e);
        }
    }

    @Override
    public ResponseEnvelope<CreateDemandDepositRec> createDemandDeposit(String bankCode, String accountName, String accountDescription) {
        // Header (userKey 없음)
        RequestHeader header = HeaderFactory.of("createDemandDeposit", apiKey);

        // 요청 JSON 평탄화
        ObjectNode root = objectMapper.createObjectNode();
        root.set("Header", objectMapper.valueToTree(header));
        root.put("bankCode", bankCode);
        root.put("accountName", accountName);
        root.put("accountDescription", accountDescription);

        try {
            String reqJson = objectMapper.writerWithDefaultPrettyPrinter().writeValueAsString(root);
            log.info("[BankAPI][createDemandDeposit] request JSON = \n{}", reqJson);

            // 단일 호출: 에러면 은행 에러 바디 읽어서 예외로 전환, 성공이면 원문 문자열로 수신
            String raw = bankWebClient.post()
                    .uri(baseUrl + createDepositPath)
                    .contentType(MediaType.APPLICATION_JSON)
                    .accept(MediaType.APPLICATION_JSON)
                    .bodyValue(root)
                    .retrieve()
                    .onStatus(status -> status.isError(), clientResponse ->
                            clientResponse.bodyToMono(String.class).flatMap(errorBody -> {
                                log.error("[BankAPI][createDemandDeposit] error body = \n{}", errorBody);
                                try {
                                    ResponseEnvelope<?> errorResp = objectMapper.readValue(
                                            errorBody,
                                            objectMapper.getTypeFactory()
                                                    .constructParametricType(ResponseEnvelope.class, Object.class)
                                    );
                                    return Mono.error(new BankApiException(errorResp));
                                } catch (Exception parseEx) {
                                    return Mono.error(new RuntimeException("Bank API error, raw=" + errorBody, parseEx));
                                }
                            })
                    )
                    .bodyToMono(String.class)
                    .block();

            log.info("[BankAPI][createDemandDeposit] raw response = \n{}", raw);

            // 성공 파싱
            ResponseEnvelope<CreateDemandDepositRec> resp =
                    objectMapper.readValue(
                            raw,
                            objectMapper.getTypeFactory()
                                    .constructParametricType(ResponseEnvelope.class, CreateDemandDepositRec.class)
                    );

            log.info("[BankAPI][createDemandDeposit] parsed response = {}", resp);
            return resp;

        } catch (Exception e) {
            log.error("[BankAPI][createDemandDeposit] error", e);
            throw new RuntimeException("Bank API call failed", e);
        }
    }
}
