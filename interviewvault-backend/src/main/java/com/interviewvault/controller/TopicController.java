package com.interviewvault.controller;

import com.interviewvault.dto.response.QuestionSummaryResponse;
import com.interviewvault.dto.response.TopicResponse;
import com.interviewvault.entity.Difficulty;
import com.interviewvault.security.CustomUserDetails;
import com.interviewvault.service.QuestionService;
import com.interviewvault.service.TopicService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/topics")
@RequiredArgsConstructor
public class TopicController {

    private final TopicService topicService;
    private final QuestionService questionService;

    @GetMapping
    public List<TopicResponse> getAllTopics(
            @RequestParam(required = false) String keyword) {
        if (keyword != null && !keyword.isBlank()) {
            return topicService.searchByName(keyword, true);
        }
        return topicService.getAllTopics();
    }

    @GetMapping("/search")
    public List<TopicResponse> searchTopics(
            @RequestParam String keyword,
            @RequestParam(defaultValue = "true") boolean startsWith) {
        return topicService.searchByName(keyword, startsWith);
    }

    /**
     * Approved questions for a topic, optionally filtered by difficulty.
     * userStatus is stamped per question when the caller is authenticated
     * (same solved/attempted state reflected across all companies and topics).
     * GET /api/topics/3/questions?difficulty=EASY
     */
    @GetMapping("/{topicId}/questions")
    public List<QuestionSummaryResponse> getQuestionsByTopic(
            @PathVariable Long topicId,
            @RequestParam(required = false) Difficulty difficulty,
            Authentication auth) {
        Long userId = (auth != null && auth.isAuthenticated()
                && auth.getPrincipal() instanceof CustomUserDetails u) ? u.getUserId() : null;
        return questionService.getApprovedByTopic(topicId, difficulty, userId);
    }
}

