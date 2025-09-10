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
@Table(name = "loan")
public class Loan {
    @Id
    @Column(name = "loan_uuid", length = 36)
    private String loanUuid;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "relation_uuid", nullable = false,
            foreignKey = @ForeignKey(name = "fk_loan_relation_uuid"))
    private ParentRelation relation;

    @Column(name = "loan_amount", nullable = false)
    private Long loanAmount;

    @Builder.Default
    @Column(name = "loan_repayment", nullable = false)
    private Long loanRepayment = 0L;

    @Column(name = "loan_date")
    private LocalDateTime loanDate;

    @Column(name = "loan_due")
    private LocalDateTime loanDue;

    @Column(name = "loan_content", length = 1000)
    private String loanContent;

    @CreationTimestamp
    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @UpdateTimestamp
    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;

    @Column(name = "is_loaned", nullable = false)
    private boolean loaned; // TINYINT(1) ↔ boolean
}
