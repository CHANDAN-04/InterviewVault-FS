package com.interviewvault.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

/**
 * Records every code submission a student makes for a question.
 * Multiple submissions per (user, question) are allowed.
 * Progress (ATTEMPTED / SOLVED) is tracked separately in user_progress.
 */
@Entity
@Table(
    name = "code_submissions",
    indexes = {
        @Index(name = "idx_code_submissions_user_question", columnList = "user_id, question_id"),
        @Index(name = "idx_code_submissions_user_id",       columnList = "user_id"),
        @Index(name = "idx_code_submissions_status",        columnList = "status")
    }
)
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CodeSubmission {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "submission_id")
    private Long submissionId;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "question_id", nullable = false)
    private Question question;

    /** Language key accepted by OnlineCompiler, e.g. "python", "java", "cpp". */
    @Column(name = "language", nullable = false, length = 50)
    private String language;

    @Column(name = "source_code", columnDefinition = "TEXT", nullable = false)
    private String sourceCode;

    /** Lifecycle: PENDING → RUNNING → ACCEPTED | REJECTED */
    @Column(name = "status", nullable = false, length = 20,
            columnDefinition = "VARCHAR(20) DEFAULT 'PENDING'")
    @Builder.Default
    private String status = "PENDING";

    /** Number of test cases whose actual output matched expected output. */
    @Column(name = "passed_count", nullable = false)
    @Builder.Default
    private Integer passedCount = 0;

    /** Always 5 for the current schema (2 public + 3 hidden). */
    @Column(name = "total_tests", nullable = false)
    @Builder.Default
    private Integer totalTests = 0;

    /** Average execution time in milliseconds across all 5 test cases; null on compile error. */
    @Column(name = "execution_time")
    private Integer executionTime;

    /** Peak memory in KB reported by the compiler API; null on compile error. */
    @Column(name = "memory_used")
    private Integer memoryUsed;

    /** Timestamp when the student clicked Submit; set once, never updated. */
    @Column(name = "submitted_at", nullable = false, updatable = false)
    private LocalDateTime submittedAt;

    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;

    @PrePersist
    protected void onCreate() {
        LocalDateTime now = LocalDateTime.now();
        this.createdAt   = now;
        this.updatedAt   = now;
        if (this.submittedAt == null) {
            this.submittedAt = now;
        }
    }

    @PreUpdate
    protected void onUpdate() {
        this.updatedAt = LocalDateTime.now();
    }
}
