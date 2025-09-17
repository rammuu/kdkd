package com.e106.kdkd.boxes.dto.request;

import java.time.LocalDate;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class CreateSaveBoxInfo {

    String boxName;
    Long saving;
    LocalDate expirationDate;
    Long target;

}
