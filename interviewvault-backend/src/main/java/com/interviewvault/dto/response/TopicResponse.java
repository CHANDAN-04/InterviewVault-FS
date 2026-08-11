package com.interviewvault.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class TopicResponse {
    private Long topicId;
    private String name;
    private String description;
    /** Total approved questions in this topic. */
    private long questionCount;
    /** Approved questions by difficulty - useful for the dashboard topic cards. */
    private long easyCount;
    private long mediumCount;
    private long hardCount;
}
