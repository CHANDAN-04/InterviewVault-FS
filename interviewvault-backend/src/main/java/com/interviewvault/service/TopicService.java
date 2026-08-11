package com.interviewvault.service;

import com.interviewvault.dto.request.TopicRequest;
import com.interviewvault.dto.response.TopicResponse;

import java.util.List;

public interface TopicService {

    List<TopicResponse> getAllTopics();

    List<TopicResponse> searchByName(String keyword, boolean startsWith);

    TopicResponse create(TopicRequest request);

    TopicResponse update(Long topicId, TopicRequest request);

    void delete(Long topicId);
}
