package com.e106.kdkd.global.common.entity;

import com.e106.kdkd.global.common.enums.MissionStatus;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.time.LocalDateTime;

@Entity
@Builder
@AllArgsConstructor
@NoArgsConstructor
@Data
@Table(name = "mission")
public class Mission {
    @Id
    @Column(name = "mission_uuid", length = 36)
    private String missionUuid;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "relation_uuid", nullable = false,
            foreignKey = @ForeignKey(name = "fk_mission_relation_uuid"))
    private ParentRelation relation;

    @Column(name = "mission_title", length = 20, nullable = false)
    private String missionTitle;

    @Column(name = "mission_content", length = 255, nullable = false)
    private String missionContent;

    @Column(nullable = false)
    private Long reward = 0L;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 30)
    private MissionStatus status;

    @CreationTimestamp
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @UpdateTimestamp
    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;

    @Column(name = "start_at")
    private LocalDateTime startAt;

    @Column(name = "end_at")
    private LocalDateTime endAt;

    @PrePersist
    void prePersist() {
        if (status == null) status = MissionStatus.IN_PROGRESS;
    }
}
