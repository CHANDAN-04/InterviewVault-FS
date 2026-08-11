package com.interviewvault.mapper;

import com.interviewvault.dto.response.TopicResponse;
import com.interviewvault.entity.Difficulty;
import com.interviewvault.entity.Topic;
import org.springframework.stereotype.Component;

import java.util.Map;

@Component
public class TopicMapper {

    public TopicResponse toResponse(Topic topic) {
        return toResponse(topic, Map.of());
    }

    public TopicResponse toResponse(Topic topic, Map<Difficulty, Long> counts) {
        if (topic == null) {
            return null;
        }
        long easy   = counts.getOrDefault(Difficulty.EASY,   0L);
        long medium = counts.getOrDefault(Difficulty.MEDIUM, 0L);
        long hard   = counts.getOrDefault(Difficulty.HARD,   0L);
        return TopicResponse.builder()
                .topicId(topic.getTopicId())
                .name(topic.getName())
                .description(topic.getDescription())
                .easyCount(easy)
                .mediumCount(medium)
                .hardCount(hard)
                .questionCount(easy + medium + hard)
                .build();
    }
}
