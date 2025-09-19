package com.e106.kdkd.missions.controller;


//@Tag(name = "미션 도메인 컨트롤러", description = "미션 도메인 API 엔드포인트")
//@RestController
//@RequiredArgsConstructor
//@RequestMapping("/parents")
//@Slf4j
public class MissionController {
//
//    private final MissionService missionService;
//    private final ParentService parentService;
//
//
//    @PostMapping("/missions")
//    @Operation(summary = "미션 등록 API")
//    public ResponseEntity<String> createMission(
//        @Valid @RequestBody RequestMissionInfo requestMissionInfo,
//        @AuthenticationPrincipal Object principal
//    ) {
//        String parentUuid = principal.toString();
//
//        log.debug("미션 등록 수행");
//        missionService.createMission(parentUuid, requestMissionInfo);
//        return ResponseEntity.ok("미션 등록에 성공했습니다.");
//    }
//
//    @GetMapping("/missions/list/parents")
//    @Operation(summary = "부모가 자녀의 미션 목록 조회 API")
//    public ResponseEntity<List<MissionInfo>> getMissionsFromParent(
//        @RequestParam String childUuid,
//        @AuthenticationPrincipal Object principal
//    ) {
//        String parentUuid = principal.toString();
//
//        log.debug("부모 자녀 연결 관계 확인");
//        parentService.checkRelation(parentUuid, childUuid);
//
//        log.debug("미션 리스트 조회 수행");
//        List<MissionInfo> missionInfoList = missionService.queryMissionInfoList(childUuid);
//        return ResponseEntity.ok(missionInfoList);
//    }
//
//    @GetMapping("/missions/list/children")
//    @Operation(summary = "자녀 자신의 미션 목록 조회 API")
//    public ResponseEntity<List<MissionInfo>> getMissionsFromChild(
//        @AuthenticationPrincipal Object principal
//    ) {
//        String childUuid = principal.toString();
//
//        log.debug("미션 리스트 조회 수행");
//        List<MissionInfo> missionInfoList = missionService.queryMissionInfoList(childUuid);
//        return ResponseEntity.ok(missionInfoList);
//    }
//
//    @GetMapping("/missions/{missionUuid}/detail")
//    @Operation(summary = "미션 상세 정보 조회 API")
//    public ResponseEntity<MissionDetail> getMissionDetail(
//        @PathVariable String missionUuid
//    ) {
//        log.debug("미션 상세 정보 조회 수행");
//        MissionDetail missionDetail = missionService.queryMissionDetail(missionUuid);
//        return ResponseEntity.ok(missionDetail);
//    }
//
//    @Hidden
//    @PostMapping("/missions/{missionUuid}/success")
//    @Operation(summary = "미션 성공 처리 API")
//    public ResponseEntity<String> successMission(
//        @PathVariable String missionUuid
//    ) {
//        log.debug("미션 성공 처리 수행");
//        missionService.successMission(missionUuid);
//        return ResponseEntity.ok("미션 성공 처리 완료");
//    }
//
//    @DeleteMapping("/missions/{missionUuid}")
//    @Operation(summary = "미션 삭제 API")
//    public ResponseEntity<String> deleteMission(
//        @PathVariable String missionUuid
//    ) {
//        log.debug("미션 삭제 수행");
//        missionService.deleteMission(missionUuid);
//        return ResponseEntity.ok("미션 삭제 성공");
//    }
//
//    @PutMapping("/missions/{missionUuid}")
//    @Operation(summary = "미션 수정 API")
//    public ResponseEntity<String> updateMission(
//        @PathVariable String missionUuid,
//        @RequestBody RequestMissionInfo requestMissionInfo
//    ) {
//        log.debug("미션 수정 수행");
//        missionService.updateMission(missionUuid, requestMissionInfo);
//        return ResponseEntity.ok("미션 수정 성공");
//    }

    //    @PostMapping("/missions/{missionUuid}/detail")
//    @Operation(summary = "미션 완료 요청 API")
//    @Hidden
//    public ResponseEntity<String> requestMissionSuccess(
//        @PathVariable String missionUuid
//    ) {
//        String childUuid = "aae3c6a1-8f75-11f0-a2fd-00155d6e6390";
//        log.debug("미션 완료 요청 수행");
//        missionService.requestMissionSuccess(childUuid, missionUuid);
//        return ResponseEntity.ok("미션 완료 요청 성공");
//    }

}
