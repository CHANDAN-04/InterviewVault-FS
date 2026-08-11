package com.interviewvault.dto.response;

import com.interviewvault.entity.Difficulty;
import com.interviewvault.entity.ProgressStatus;
import com.interviewvault.entity.QuestionStatus;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;

/**
 * Lightweight shape used for question list/search screens
 * (company-wise list, topic list, search results) - avoids shipping full solution text.
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class QuestionSummaryResponse {
    private Long questionId;
    private String title;
    private String topicName;
    private Difficulty difficulty;
    private QuestionStatus status;
    private String externalLink;
    /** Companies known to ask this question - shown on topic/search results for quick context. */
    private List<String> companyNames;
    /**
     * Current user's progress on this question (ATTEMPTED / SOLVED / BOOKMARKED).
     * Null when the request is unauthenticated or the user hasn't interacted with this question.
     * Reflects the same value across every company that shares this question.
     */
    private ProgressStatus userStatus;
}
