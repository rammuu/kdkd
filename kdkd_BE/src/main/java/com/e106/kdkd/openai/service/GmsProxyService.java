package com.e106.kdkd.openai.service;

import com.fasterxml.jackson.databind.JsonNode;
import java.util.Map;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.reactive.function.client.WebClient;

@Service
@RequiredArgsConstructor
@Slf4j
public class GmsProxyService {

    private final WebClient webClient;

    @Value("${gms.key:${GMS_KEY:}}")
    private String gmsKeyDefault;

    @Value("${ai.default-model:gpt-5}")
    private String defaultModel;

    private static final String BASE = "https://gms.ssafy.io/gmsapi/api.openai.com/v1";

    /** 질문만 받아 기본 모델(gpt-5)로 호출 */
    public String ask(String question) {
        return callModel(defaultModel, question, null);
    }

    /** 모델 호출 후 오직 text만 반환 */
    public String callModel(String model, String input, String gmsKeyOverride) {
        String effectiveModel = (model == null || model.isBlank()) ? defaultModel : model;
        String key = (gmsKeyOverride != null && !gmsKeyOverride.isBlank()) ? gmsKeyOverride : gmsKeyDefault;

        if (key == null || key.isBlank()) {
            throw new IllegalStateException("GMS key not configured.");
        }

        Map<String, Object> body = Map.of("model", effectiveModel, "input", input);
        boolean isGemini = effectiveModel.toLowerCase().startsWith("gemini");
        String url = isGemini ? (BASE + "/responses?key=" + key) : (BASE + "/responses");

        WebClient.RequestBodySpec req = webClient.post().uri(url)
            .header("Content-Type", "application/json");
        if (!isGemini) req = req.header("Authorization", "Bearer " + key);

        JsonNode res = req.bodyValue(body).retrieve()
            .bodyToMono(JsonNode.class)
            .block();

        // === ★ 핵심: text만 깔끔히 추출 ===
        String onlyText = extractText(res);
        return onlyText != null ? onlyText : "";
    }

    /** GMS /responses 스펙에서 text만 뽑기 (견고하게) */
    private String extractText(JsonNode res) {
        if (res == null) return null;

        // 1) /v1/responses 표준: output[] 안에서 type=message → content[].type=output_text 의 text
        JsonNode output = res.path("output");
        if (output.isArray()) {
            StringBuilder sb = new StringBuilder();
            for (JsonNode node : output) {
                if ("message".equals(node.path("type").asText())) {
                    JsonNode content = node.path("content");
                    if (content.isArray()) {
                        for (JsonNode c : content) {
                            // 주로 output_text, 혹은 text 필드가 직접 있을 수 있음
                            if ("output_text".equals(c.path("type").asText()) && c.has("text")) {
                                sb.append(c.path("text").asText());
                            } else if (c.has("text")) {
                                sb.append(c.path("text").asText());
                            }
                        }
                    }
                }
            }
            if (sb.length() > 0) return sb.toString();
        }

        // 2) (Fallback) 예전 chat/completions 스타일
        JsonNode choices = res.path("choices");
        if (choices.isArray() && choices.size() > 0) {
            String text = choices.get(0).path("message").path("content").asText(null);
            if (text != null && !text.isBlank()) return text;
        }

        // 3) (Fallback) 혹시 top-level의 간단 text가 있을 때
        if (res.has("text")) {
            String t = res.path("text").asText(null);
            if (t != null && !t.isBlank()) return t;
        }

        // 못 찾으면 null
        return null;
    }
}