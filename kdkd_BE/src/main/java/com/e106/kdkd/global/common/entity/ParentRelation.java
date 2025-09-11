package com.e106.kdkd.global.common.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.CreationTimestamp;

import java.time.LocalDateTime;

@Entity
@Builder
@AllArgsConstructor
@NoArgsConstructor
@Data
@Table(name = "parent_relation")
public class ParentRelation {
    @Id
    @Column(name = "relation_uuid", columnDefinition = "CHAR(36)")
    private String relationUuid;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "parent_uuid", nullable = false,
            foreignKey = @ForeignKey(name = "fk_pc_parent_uuid"))
    private User parent;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "child_uuid", nullable = false,
            foreignKey = @ForeignKey(name = "fk_pc_child_uuid"))
    private User child;

    @CreationTimestamp
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;
}
