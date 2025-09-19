package com.e106.kdkd.boxes.controller;

//@Tag(name = "모으기 상자 도메인 컨트롤러", description = "모으기 상자 API 엔드포인트")
//@RestController
//@RequiredArgsConstructor
//@RequestMapping("/boxes")
//@Slf4j
public class SaveBoxController {
//
//    private final SaveBoxService saveBoxService;
//
//    @PostMapping("")
//    @Operation(summary = "모으기 상자 추가 API")
//    public ResponseEntity<String> createSaveBox(
//        @Valid @RequestPart RequestSaveBoxInfo requestSaveBoxInfo,
//        @RequestPart("file") MultipartFile file,
//        @AuthenticationPrincipal CustomPrincipal principal) {
//
//        String childUuid = principal.userUuid();
//        log.debug("childUuid : {}", childUuid);
//        saveBoxService.createSaveBox(childUuid, requestSaveBoxInfo, file);
//
//        return ResponseEntity.ok("save box 생성 성공");
//    }
//
//    @PutMapping("/{boxUuid}")
//    @Operation(summary = "모으기 상자 수정 API")
//    public ResponseEntity<String> updateSaveBox(
//        @PathVariable String boxUuid,
//        @RequestPart("file") MultipartFile file,
//        @Valid @RequestPart RequestSaveBoxInfo requestSaveBoxInfo,
//        @AuthenticationPrincipal CustomPrincipal principal) {
//
//        String childUuid = principal.userUuid();
//        log.debug("childUuid : {}", childUuid);
//
//        saveBoxService.updateSaveBox(childUuid, boxUuid, requestSaveBoxInfo, file);
//
//        return ResponseEntity.ok("save box 수정 성공");
//    }
//
//    @GetMapping("/list/children")
//    @Operation(summary = "모으기 상자 목록 조회(자녀 입장) API")
//    public ResponseEntity<List<SaveBoxInfo>> getSaveBoxInfoListByChildren(
//        @RequestParam BoxStatus boxStatus,
//        @AuthenticationPrincipal CustomPrincipal principal) {
//
//        String childUuid = principal.userUuid();
//        log.debug("childUuid : {}", childUuid);
//
//        List<SaveBoxInfo> saveBoxInfoList = saveBoxService.querySaveBoxInfoList(childUuid,
//            boxStatus);
//        return ResponseEntity.ok(saveBoxInfoList);
//    }
//
//    @GetMapping("/list/parents")
//    @Operation(summary = "모으기 상자 목록 조회(부모 입장) API")
//    public ResponseEntity<List<SaveBoxInfo>> getSaveBoxInfoListByParents(
//        @RequestParam String childUuid,
//        @RequestParam BoxStatus boxStatus,
//        @AuthenticationPrincipal CustomPrincipal principal) {
//
//        String parentUuid = principal.userUuid();
//        log.debug("parentUuid : {}", parentUuid);
//
//        List<SaveBoxInfo> saveBoxInfoList = saveBoxService.querySaveBoxInfoList(childUuid,
//            boxStatus);
//        return ResponseEntity.ok(saveBoxInfoList);
//    }
//
//    @GetMapping("/{boxUuid}")
//    @Operation(summary = "모으기 상자 상세 조회 API")
//    public ResponseEntity<SaveBoxDetail> getSaveBoxDetail(
//        @PathVariable String boxUuid,
//        @AuthenticationPrincipal CustomPrincipal principal) {
//
//        String userUuid = principal.userUuid();
//        log.debug("childUuid : {}", userUuid);
//
//        SaveBoxDetail saveBoxDetail = saveBoxService.querySaveBoxDetail(boxUuid);
//        return ResponseEntity.ok(saveBoxDetail);
//    }
//
//    @PostMapping("/{boxUuid}/success")
//    @Operation(summary = "모으기 상자 성공 처리 API")
//    public ResponseEntity<String> successSaveBox(
//        @PathVariable String boxUuid,
//        @AuthenticationPrincipal CustomPrincipal principal) {
//
//        String childUuid = principal.userUuid();
//        log.debug("childUuid : {}", childUuid);
//
//        saveBoxService.successSaveBox(childUuid, boxUuid);
//        return ResponseEntity.ok("모으기 상자 성공 처리 완료");
//    }
//
//    @DeleteMapping("/{boxUuid}")
//    @Operation(summary = "모으기 상자 삭제 API")
//    public ResponseEntity<String> deleteSaveBox(
//        @PathVariable String boxUuid,
//        @AuthenticationPrincipal CustomPrincipal principal) {
//
//        String childUuid = principal.userUuid();
//        log.debug("childUuid : {}", childUuid);
//
//        saveBoxService.deleteSaveBox(childUuid, boxUuid);
//        return ResponseEntity.ok("모으기 상자 삭제 성공");
//    }


}
