package com.interviewvault.mapper;

import com.interviewvault.dto.response.ProgressResponse;
import com.interviewvault.entity.UserProgress;
import org.springframework.stereotype.Component;

@Component
public class ProgressMapper {

    public ProgressResponse toResponse(UserProgress p) {
        return ProgressResponse.builder()
                .progressId(p.getProgressId())
                .questionId(p.getQuestion().getQuestionId())
                .questionTitle(p.getQuestion().getTitle())
                .topicName(p.getQuestion().getTopic() != null ? p.getQuestion().getTopic().getName() : null)
                .difficulty(p.getQuestion().getDifficulty())
                .status(p.getStatus())
                .updatedAt(p.getUpdatedAt())
                .build();
    }
}
