package com.interviewvault.dto.response;

import com.interviewvault.entity.Difficulty;
import com.interviewvault.entity.ProgressStatus;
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
public class ProgressResponse {
    private Long progressId;
    private Long questionId;
    private String questionTitle;
    private String topicName;
    private Difficulty difficulty;
    private ProgressStatus status;
    private LocalDateTime updatedAt;
}
