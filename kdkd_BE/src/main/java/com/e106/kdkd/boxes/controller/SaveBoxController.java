package com.e106.kdkd.boxes.controller;

import com.e106.kdkd.boxes.dto.request.CreateSaveBoxInfo;
import com.e106.kdkd.boxes.repository.SaveBoxRepository;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Tag(name = "모으기 상자 도메인 컨트롤러", description = "보으기 상자 API 엔드포인트")
@RestController
@RequiredArgsConstructor
@RequestMapping("/boxes")
@Slf4j
public class SaveBoxController {

    private final SaveBoxRepository saveBoxRepository;

    @PostMapping("")
    @Operation(summary = "모으기 상자 추가 API")
    public ResponseEntity<?> createSaveBox(
        @Valid @RequestBody CreateSaveBoxInfo createSaveBoxInfo,
        @AuthenticationPrincipal Object principal) {

//        String childUuid = principal.toString();
//        log.debug("save box 생성 시작");
//        saveBoxRepository.createSaveBox(childUuid, createSaveBoxInfo);

        return ResponseEntity.ok("save box 생성 성공");
    }

}
