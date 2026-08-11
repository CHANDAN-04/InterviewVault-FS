package com.interviewvault.service.impl;

import com.interviewvault.dto.request.TopicRequest;
import com.interviewvault.dto.response.TopicResponse;
import com.interviewvault.entity.Difficulty;
import com.interviewvault.entity.Topic;
import com.interviewvault.exception.DuplicateResourceException;
import com.interviewvault.exception.ResourceNotFoundException;
import com.interviewvault.mapper.TopicMapper;
import com.interviewvault.repository.QuestionRepository;
import com.interviewvault.repository.TopicRepository;
import com.interviewvault.service.TopicService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class TopicServiceImpl implements TopicService {

    private final TopicRepository topicRepository;
    private final QuestionRepository questionRepository;
    private final TopicMapper topicMapper;

    @Override
    @Transactional(readOnly = true)
    public List<TopicResponse> getAllTopics() {
        // Single aggregate query → Map<topicId, Map<Difficulty, count>>
        Map<Long, Map<Difficulty, Long>> countsMap = new HashMap<>();
        for (Object[] row : questionRepository.countApprovedGroupedByTopicAndDifficulty()) {
            Long topicId   = (Long)       row[0];
            Difficulty diff = (Difficulty) row[1];
            Long count     = (Long)       row[2];
            countsMap.computeIfAbsent(topicId, k -> new HashMap<>()).put(diff, count);
        }

        return topicRepository.findAll().stream()
                .map(t -> topicMapper.toResponse(t,
                        countsMap.getOrDefault(t.getTopicId(), Map.of())))
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<TopicResponse> searchByName(String keyword, boolean startsWith) {
        List<Topic> topics = startsWith
                ? topicRepository.findByNameStartingWithIgnoreCase(keyword)
                : topicRepository.findByNameContainingIgnoreCase(keyword);
        return topics.stream().map(topicMapper::toResponse).toList();
    }

    @Override
    @Transactional
    public TopicResponse create(TopicRequest request) {
        if (topicRepository.existsByNameIgnoreCase(request.getName())) {
            throw new DuplicateResourceException("A topic named '" + request.getName() + "' already exists");
        }
        Topic topic = Topic.builder()
                .name(request.getName())
                .description(request.getDescription())
                .build();
        return topicMapper.toResponse(topicRepository.save(topic));
    }

    @Override
    @Transactional
    public TopicResponse update(Long topicId, TopicRequest request) {
        Topic topic = topicRepository.findById(topicId)
                .orElseThrow(() -> new ResourceNotFoundException("Topic not found with id: " + topicId));
        topic.setName(request.getName());
        topic.setDescription(request.getDescription());
        return topicMapper.toResponse(topicRepository.save(topic));
    }

    @Override
    @Transactional
    public void delete(Long topicId) {
        Topic topic = topicRepository.findById(topicId)
                .orElseThrow(() -> new ResourceNotFoundException("Topic not found with id: " + topicId));
        topicRepository.delete(topic);
    }
}
