package com.e106.kdkd.boxes.repository;

import com.e106.kdkd.global.common.entity.SaveBox;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface SaveBoxRepository extends JpaRepository<SaveBox, String> {
    
}
