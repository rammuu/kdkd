package com.e106.kdkd.boxes.controller;

import com.e106.kdkd.boxes.dto.request.RequestSaveBoxInfo;
import com.e106.kdkd.boxes.repository.SaveBoxRepository;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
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
        @Valid @RequestBody RequestSaveBoxInfo requestSaveBoxInfo,
        @AuthenticationPrincipal Object principal) {

//        String childUuid = principal.toString();
//        log.debug("childUuid : {}", childUuid);
//        saveBoxRepository.createSaveBox(childUuid, requestSaveBoxInfo);

        return ResponseEntity.ok("save box 생성 성공");
    }

    @PutMapping("/{boxUuid}")
    @Operation(summary = "모으기 상자 수정 API")
    public ResponseEntity<?> updateSaveBox(
        @PathVariable String boxUuid,
        @Valid @RequestBody RequestSaveBoxInfo requestSaveBoxInfo,
        @AuthenticationPrincipal Object principal) {

//        String childUuid = principal.toString();
//        log.debug("childUuid : {}", childUuid);
//
//        saveBoxRepository.updateSaveBox(childUuid, requestSaveBoxInfo);

        return ResponseEntity.ok("save box 수정 성공");
    }

    @GetMapping("")
    @Operation(summary = "모으기 상자 목록 조회 API")
    public ResponseEntity<?> getSaveBoxes(
        @AuthenticationPrincipal Object principal) {
        String childUuid = principal.toString();
        log.debug("childUuid : {}", childUuid);

//       List<> saveBoxRepository.querySaveBoxes(childUuid);
        return null;
    }


}
