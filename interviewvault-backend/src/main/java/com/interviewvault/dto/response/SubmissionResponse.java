package com.interviewvault.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SubmissionResponse {

    private Long submissionId;

    /** ACCEPTED | REJECTED */
    private String status;

    /** e.g. "Passed 3 / 5" — hidden test inputs/outputs are never included */
    private String message;

    private Integer passedCount;
    private Integer totalTests;
    private Integer executionTime;
    private Integer memoryUsed;

    private String progressStatus;
    private LocalDateTime submittedAt;
}
