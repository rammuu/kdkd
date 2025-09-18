package com.e106.kdkd.missions.service;

import com.e106.kdkd.global.common.entity.Alert;
import com.e106.kdkd.global.common.entity.Mission;
import com.e106.kdkd.global.common.entity.ParentRelation;
import com.e106.kdkd.global.common.entity.User;
import com.e106.kdkd.global.common.enums.MissionStatus;
import com.e106.kdkd.global.exception.ResourceNotFoundException;
import com.e106.kdkd.global.exception.UserNotFoundException;
import com.e106.kdkd.global.repository.AlertRepository;
import com.e106.kdkd.missions.dto.request.RequestMissionInfo;
import com.e106.kdkd.missions.dto.response.MissionDetail;
import com.e106.kdkd.missions.dto.response.MissionInfo;
import com.e106.kdkd.missions.repository.MissionRepository;
import com.e106.kdkd.parents.repository.ParentRelationRepository;
import com.e106.kdkd.users.repository.UserRepository;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Slf4j
public class MissionServiceImpl implements MissionService {

    private final ParentRelationRepository parentRelationRepository;
    private final MissionRepository missionRepository;
    private final UserRepository userRepository;
    private final AlertRepository alertRepository;


    @Transactional
    @Override
    public void createMission(String parentUuid, RequestMissionInfo requestMissionInfo) {
        log.debug("연결된 관계 조회");
        ParentRelation parentRelation = parentRelationRepository.findByParent_UserUuidAndChild_UserUuid(
            parentUuid, requestMissionInfo.getChildUuid());
        if (parentRelation == null) {
            throw new IllegalArgumentException("연결된 자녀가 아닙니다.");
        }

        log.debug("mission 객체 초기화");
        Mission mission = Mission.builder()
            .missionUuid(UUID.randomUUID().toString())
            .relation(parentRelation)
            .missionTitle(requestMissionInfo.getMissionTitle())
            .missionContent(requestMissionInfo.getMissionContent())
            .reward(requestMissionInfo.getReward())
            .status(MissionStatus.IN_PROGRESS)
            .createdAt(LocalDateTime.now())
            .startAt(LocalDateTime.now())
            .endAt(requestMissionInfo.getEndAt())
            .build();
        log.debug("생성한 객체 db 저장");
        missionRepository.save(mission);
    }

    @Transactional
    @Override
    public List<MissionInfo> queryMissionInfoList(String childUuid) {
        log.debug("{}을 통해 ParentRelation 조회", childUuid);
        ParentRelation parentRelation = parentRelationRepository.findByChild_UserUuid(childUuid);
        if (parentRelation == null) {
            throw new IllegalArgumentException("연결된 관계가 없습니다. childUuid=" + childUuid);
        }

        log.debug("mission 리스트 조회");
        List<Mission> missions = missionRepository.findAllByRelation_RelationUuid(
            parentRelation.getRelationUuid());

        LocalDateTime now = LocalDateTime.now();
        int changed = 0;

        log.debug("Mission Status 갱신 및 MissionInfo 리스트 생성");
        List<MissionInfo> missionInfoList = new ArrayList<>();
        for (Mission m : missions) {
            if (m.getEndAt() != null
                && m.getEndAt().isBefore(now)
                && (m.getStatus() == MissionStatus.IN_PROGRESS
                || m.getStatus() == MissionStatus.WAITING_REWARD)) {
                m.setStatus(MissionStatus.FAILED);
            }
            MissionInfo missionInfo = new MissionInfo(m);
            missionInfoList.add(missionInfo);
        }
        log.debug("만료로 전환된 미션 수: {}", changed);

        return missionInfoList;
    }

    @Override
    public MissionDetail queryMissionDetail(String missionUuid) {
        log.debug("미션 조회");
        Mission mission = missionRepository.findById(missionUuid).orElseThrow(
            () -> new IllegalArgumentException("존재하지 않는 mission입니다."));
        MissionDetail missionDetail = new MissionDetail(mission);
        return missionDetail;
    }

    @Transactional
    @Override
    public void requestMissionSuccess(String childUuid, String missionUuid) {
        log.debug(" 미션 조회");
        Mission mission = missionRepository.findById(missionUuid).orElseThrow(
            () -> new IllegalArgumentException("존재하지 않는 미션입니다."));

        log.debug("미션 status 검증");
        if (mission.getStatus() != MissionStatus.IN_PROGRESS) {
            throw new IllegalArgumentException("미션 완료 요청 보낼 수 없는 Status입니다.");
        }

        log.debug("해당 child User 객체 조회");
        User child = userRepository.findById(childUuid).orElseThrow(
            () -> new UserNotFoundException("해당 child는 존재하지 않는 유저입니다."));

        log.debug("ParentRelation 조회");
        ParentRelation parentRelation = parentRelationRepository.findByChild_UserUuid(childUuid);

        String content =
            "자녀 " + child.getName() + "님이 미션(" + mission.getMissionTitle() + ") 승인 요청을 하였습니다.";

        log.debug("alert 초기화");
        Alert alert = Alert.builder()
            .alertUuid(UUID.randomUUID().toString())
            .sender(child)
            .receiver(parentRelation.getParent())
            .content(content)
            .createdAt(LocalDateTime.now())
            .build();

        log.debug("alert db 저장");
        alertRepository.save(alert);
    }

    @Transactional
    @Override
    public void successMission(String missionUuid) {
        Mission mission = missionRepository.findById(missionUuid).orElseThrow(
            () -> new ResourceNotFoundException("존재하지 않는 missionUuid입니다."));

        if (mission.getStatus() != MissionStatus.IN_PROGRESS) {
            throw new IllegalArgumentException("IN_PROGRESS가 아닌 미션은 성공처리 할 수 없습니다.");
        }
        mission.setStatus(MissionStatus.SUCCESS);
        /*
        계좌이체 설정 (잔액이 해당금액보다 없을때는 오류반환)
         */

    }

    @Transactional
    @Override
    public void deleteMission(String missionUuid) {
        if (!missionRepository.existsById(missionUuid)) {
            throw new IllegalArgumentException("존재하지 않는 mission 입니다.");
        }
        missionRepository.deleteById(missionUuid);
    }

    @Transactional
    @Override
    public void updateMission(String missionUuid, RequestMissionInfo requestMissionInfo) {
        Mission mission = missionRepository.findById(missionUuid).orElseThrow(
            () -> new IllegalArgumentException("업데이트 할 mission이 존재하지 않습니다."));
        if (mission.getStatus() != MissionStatus.IN_PROGRESS) {
            throw new IllegalArgumentException("IN_PROGRESS 상태가 아닌 미션은 수정할 수 없습니다.");
        }
        // 더티 체킹 업데이트
        mission.updateApply(requestMissionInfo);
    }
}
