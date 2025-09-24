package com.e106.kdkd.boxes.repository;

import com.e106.kdkd.global.common.entity.SaveBox;
import com.e106.kdkd.global.common.enums.BoxStatus;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface SaveBoxRepository extends JpaRepository<SaveBox, String> {

    List<SaveBox> findAllByChildren_UserUuidAndStatusOrderByCreatedAtDesc(String childUuid,
        BoxStatus boxStatus);

    List<SaveBox> findAllByChildren_UserUuid(String userUuid);
}
