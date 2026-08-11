package com.interviewvault.entity;

import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.Check;

import java.time.LocalDateTime;

/**
 * Represents a single test case for a coding question.
 *
 * Schema rules enforced at DB level:
 *   - display_order must be 1–5  (CHECK constraint)
 *   - (question_id, display_order) is UNIQUE
 *   - is_public = true  for orders 1–2 (public),  false for orders 3–5 (hidden)
 *     (enforced by application layer + CHECK constraint below)
 */
@Entity
@Check(constraints = "display_order BETWEEN 1 AND 5")
@Table(
    name = "test_cases",
    uniqueConstraints = @UniqueConstraint(
        name = "uq_test_cases_question_order",
        columnNames = {"question_id", "display_order"}
    ),
    indexes = {
        @Index(name = "idx_test_cases_question_id",         columnList = "question_id"),
        @Index(name = "idx_test_cases_question_is_public",  columnList = "question_id, is_public")
    }
)
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class TestCase {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "test_case_id")
    private Long testCaseId;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "question_id", nullable = false)
    private Question question;

    @Column(name = "input_data", columnDefinition = "TEXT", nullable = false)
    private String inputData;

    @Column(name = "expected_output", columnDefinition = "TEXT", nullable = false)
    private String expectedOutput;

    /** true = visible to students before submission; false = run only on final submit */
    @Column(name = "is_public", nullable = false)
    private boolean isPublic;

    /** 1–5, enforced by CHECK constraint. Orders 1–2 are public, 3–5 are hidden. */
    @Column(name = "display_order", nullable = false)
    private Integer displayOrder;

    /** Optional human-readable note shown alongside public test cases only. */
    @Column(name = "explanation", length = 1000)
    private String explanation;

    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;

    @PrePersist
    protected void onCreate() {
        this.createdAt = LocalDateTime.now();
        this.updatedAt = LocalDateTime.now();
    }

    @PreUpdate
    protected void onUpdate() {
        this.updatedAt = LocalDateTime.now();
    }
}
