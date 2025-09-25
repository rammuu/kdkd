package com.e106.kdkd.openai.controller;

import com.e106.kdkd.global.security.CustomPrincipal;
import com.e106.kdkd.openai.service.GmsProxyService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/ai")
@RequiredArgsConstructor
@Tag(name = "AI 모델 API", description = "JWT 인증 후 GMS 프록시 호출")
public class GmsController {

    private final GmsProxyService gmsProxyService;

    @Operation(
        summary = "질문하여 답변 받기 (기본 모델: gpt-5)",
        security = @SecurityRequirement(name = "bearerAuth")
    )
    @PostMapping(value = "/ask", produces = MediaType.TEXT_PLAIN_VALUE) // ← 오직 text/plain
    public ResponseEntity<String> ask(
        @AuthenticationPrincipal CustomPrincipal principal,
        @Parameter(description = "모델에 보낼 질문", required = true,
            example = "2024년 총 생산량 요약해줘")
        @RequestParam(name = "question") String question
    ) {
        String answer = gmsProxyService.ask(question); // ← 내부에서 text만 추출
        return ResponseEntity.ok()
            .contentType(MediaType.TEXT_PLAIN)
            .body(answer);
    }
}