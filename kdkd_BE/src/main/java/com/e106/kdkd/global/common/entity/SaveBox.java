package com.e106.kdkd.global.common.entity;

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
@Table(name = "save_box")
public class SaveBox {
    @Id
    @Column(name = "box_uuid", columnDefinition = "CHAR(36)")
    private String boxUuid;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "children_uuid", nullable = false,
            foreignKey = @ForeignKey(name = "fk_savebox_child"))
    private User children;

    @Column(name = "box_name", length = 255, nullable = false)
    private String boxName;

    @Column(nullable = false)
    private Long saving = 0L;

    @Column(nullable = false)
    private Long remain = 0L;

    @Column(name = "expiration_date")
    private LocalDateTime expirationDate;

    @Column(nullable = false)
    private Long target = 0L;

    @CreationTimestamp
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @UpdateTimestamp
    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;
}
