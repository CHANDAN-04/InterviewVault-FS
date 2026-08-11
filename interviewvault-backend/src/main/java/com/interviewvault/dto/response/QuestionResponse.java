package com.interviewvault.dto.response;

import com.interviewvault.entity.Difficulty;
import com.interviewvault.entity.ProgressStatus;
import com.interviewvault.entity.QuestionStatus;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;
import java.util.List;

/**
 * Full LeetCode-style detail view: description, input/output, constraints,
 * explained solution, and the list of companies known to ask this question.
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class QuestionResponse {
    private Long questionId;
    private String title;
    private Long topicId;
    private String topicName;
    private Difficulty difficulty;
    private String description;
    private String inputFormat;
    private String outputFormat;
    private String constraints;
    private String solutionText;
    private String externalLink;
    private QuestionStatus status;
    private List<String> companies;
    private String submittedByName;
    private String approvedByName;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    /** Current user's progress (SOLVED / ATTEMPTED / BOOKMARKED). Null when unauthenticated or not interacted. */
    private ProgressStatus userStatus;
}
