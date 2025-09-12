package com.e106.kdkd.missions.service;

import com.e106.kdkd.missions.dto.request.RequestMissionInfo;
import com.e106.kdkd.missions.dto.response.MissionDetail;
import com.e106.kdkd.missions.dto.response.MissionInfo;
import java.util.List;

public interface MissionService {

    void createMission(String parentUuid, RequestMissionInfo requestMissionInfo);

    List<MissionInfo> queryMissionInfoList(String childUuid);

    MissionDetail queryMissionDetail(String missionUuid);

    void requestMissionCompletion(String childUuid, String missionUuid);

    void completeMission(String missionUuid);

    void deleteMission(String missionUuid);

    void updateMission(String missionUuid, RequestMissionInfo requestMissionInfo);
}
