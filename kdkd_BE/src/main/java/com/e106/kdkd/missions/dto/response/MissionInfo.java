package com.e106.kdkd.missions.dto.response;

import com.e106.kdkd.global.common.entity.Mission;
import com.e106.kdkd.global.common.enums.MissionStatus;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class MissionInfo {

    private String missionUuid;
    private String missionTitle;
    private Long reward;
    private MissionStatus missionStatus;

    public MissionInfo(Mission m) {
        this.missionUuid = m.getMissionUuid();
        this.missionTitle = m.getMissionTitle();
        this.reward = m.getReward();
        this.missionStatus = m.getStatus();
    }
}
