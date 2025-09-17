package com.e106.kdkd.boxes.dto.response;

import com.e106.kdkd.global.common.enums.BoxStatus;
import java.time.LocalDateTime;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class SaveBoxInfo {

    String boxUuid;
    String boxName;
    Long remain;
    Long target;
    LocalDateTime createdAt;
    BoxStatus status;

}
