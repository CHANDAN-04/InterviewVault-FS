package com.interviewvault.controller;

import com.interviewvault.dto.response.GlobalSearchResponse;
import com.interviewvault.security.CustomUserDetails;
import com.interviewvault.service.CompanyService;
import com.interviewvault.service.QuestionService;
import com.interviewvault.service.TopicService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * Single endpoint for the global search bar.
 * Returns companies, topics and questions whose names START WITH the keyword.
 * GET /api/search?keyword=I  →  { companies: [...], topics: [...], questions: [...] }
 */
@RestController
@RequestMapping("/api/search")
@RequiredArgsConstructor
public class GlobalSearchController {

    private final CompanyService companyService;
    private final TopicService topicService;
    private final QuestionService questionService;

    @GetMapping
    public GlobalSearchResponse search(
            @RequestParam String keyword,
            Authentication auth) {

        if (keyword == null || keyword.isBlank()) {
            return GlobalSearchResponse.builder()
                    .companies(java.util.List.of())
                    .topics(java.util.List.of())
                    .questions(java.util.List.of())
                    .build();
        }

        Long userId = (auth != null && auth.isAuthenticated()
                && auth.getPrincipal() instanceof CustomUserDetails u) ? u.getUserId() : null;

        return GlobalSearchResponse.builder()
                .companies(companyService.searchByName(keyword, true))
                .topics(topicService.searchByName(keyword, true))
                .questions(questionService.search(keyword, true, userId))
                .build();
    }
}
