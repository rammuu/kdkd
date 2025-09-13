package com.e106.kdkd.children.controller;

import com.e106.kdkd.children.dto.request.AutoDistributionRequest;
import com.e106.kdkd.children.dto.request.ChildrenRegisterRequest;
import com.e106.kdkd.children.dto.response.ChildrenRegisterResponse;
import com.e106.kdkd.children.service.ChildrenService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Tag(name = "자식 도메인 컨트롤러", description = "자식 도메인 API 엔드포인트")
@RestController
@RequiredArgsConstructor
@RequestMapping("/children")
@Slf4j
public class ChildrenController {

    private final ChildrenService childrenService;

    @PostMapping("/register")
    @Operation(summary = "자녀 신청 API")
    public ResponseEntity<?> registerChildren(@RequestBody ChildrenRegisterRequest request) {

        String parentName = childrenService.registerChild(request.getCode());

        ChildrenRegisterResponse response = ChildrenRegisterResponse.builder()
            .parentName(parentName)
            .build();
        return ResponseEntity.ok(response);
    }

    @PostMapping("/auto-distributions")
    @Operation(summary = "용돈 자동분배 설정")
    public ResponseEntity<String> setupAutoDistribution(
        @RequestBody AutoDistributionRequest request, @AuthenticationPrincipal Object principal) {
        String currentUserUuid = principal.toString();

        childrenService.setupAutoDistribution(currentUserUuid, request);

        return ResponseEntity.ok("자동 분배 설정 완료");
    }
}
