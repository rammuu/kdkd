package com.e106.kdkd.accounts.controller;

import com.e106.kdkd.accounts.service.SsafyApiService;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;
@RestController
@RequestMapping("/api/ssafy")
@Tag(name = "SSAFY API", description = "SSAFY OpenAPI 키 발급 및 재발급")
public class SsafyApiController {

    private final SsafyApiService service;

    public SsafyApiController(SsafyApiService service) {
        this.service = service;
    }

    @GetMapping("/issue-key")
    @ApiResponse(content = @Content(schema = @Schema(hidden = true)))
    public ResponseEntity<Map<String, Object>> issueKey() {
        return ResponseEntity.ok(service.issueApiKey());
    }

    @GetMapping("/re-issue-key")
    @ApiResponse(content = @Content(schema = @Schema(hidden = true)))
    public ResponseEntity<Map<String, Object>> reIssueKey() {
        return ResponseEntity.ok(service.reIssueApiKey());
    }
}
