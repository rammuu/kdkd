package com.e106.kdkd.global.common.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Entity
@Builder
@AllArgsConstructor
@NoArgsConstructor
@Data
@Table(name = "account_item")
public class AccountItem {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "account_item_seq")
    private Long accountItemSeq;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "account_seq", nullable = false,
            foreignKey = @ForeignKey(name = "fk_accountitem_account"))
    private Account account;

    @Column(length = 200)
    private String place;

    private Double latitude;
    private Double longitude;

    @Column(name = "transacted_at", nullable = false)
    private LocalDateTime transactedAt; // DB default CURRENT_TIMESTAMP
}
