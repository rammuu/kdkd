package com.e106.kdkd.global.common.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;


@Entity
@Builder
@AllArgsConstructor
@NoArgsConstructor
@Data
@Table(name = "account",
        uniqueConstraints = @UniqueConstraint(name = "uq_account_number", columnNames = "account_number"))
public class Account {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "account_seq")
    private Long accountSeq;

    @Column(name = "account_number", nullable = false, length = 255)
    private String accountNumber;

    @Column(name = "virtual_card", length = 255)
    private String virtualCard;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_uuid", nullable = false,
            foreignKey = @ForeignKey(name = "fk_account_user"))
    private User user;
}
