package com.interviewvault.controller;

import com.interviewvault.dto.request.QuestionRequest;
import com.interviewvault.dto.response.QuestionResponse;
import com.interviewvault.dto.response.QuestionSummaryResponse;
import com.interviewvault.entity.Difficulty;
import com.interviewvault.security.CustomUserDetails;
import com.interviewvault.service.QuestionService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Public browsing + student submission.
 * Public GET endpoints extract userId from the JWT (if present) to stamp
 * userStatus on each question so the UI can show Solved/Attempted/Bookmarked
 * badges across every company and topic that shares the question.
 */
@RestController
@RequestMapping("/api")
@RequiredArgsConstructor
public class QuestionController {

    private final QuestionService questionService;

    private static Long resolveUserId(Authentication auth) {
        if (auth != null && auth.isAuthenticated()
                && auth.getPrincipal() instanceof CustomUserDetails u) {
            return u.getUserId();
        }
        return null;
    }

    /** Dashboard: all approved questions across all topics/companies, shuffled for variety. */
    @GetMapping("/questions")
    public List<QuestionSummaryResponse> getAllApprovedQuestions(Authentication auth) {
        return questionService.getAllApproved(resolveUserId(auth));
    }

    /** Company-wise question list, filterable by topic and difficulty (Easy/Medium/Hard). */
    @GetMapping("/companies/{companyId}/questions")
    public List<QuestionSummaryResponse> getQuestionsByCompany(
            @PathVariable Long companyId,
            @RequestParam(required = false) Long topicId,
            @RequestParam(required = false) Difficulty difficulty,
            Authentication auth) {
        return questionService.getApprovedByCompany(companyId, topicId, difficulty, resolveUserId(auth));
    }

    /** Global search by question title or company name. */
    @GetMapping("/questions/search")
    public List<QuestionSummaryResponse> search(
            @RequestParam String keyword,
            @RequestParam(defaultValue = "true") boolean startsWith,
            Authentication auth) {
        return questionService.search(keyword, startsWith, resolveUserId(auth));
    }

    /** LeetCode-style detail view: description, input, output, constraints, solution. */
    @GetMapping("/questions/{questionId}")
    public QuestionResponse getQuestion(@PathVariable Long questionId, Authentication auth) {
        Long userId = (auth != null && auth.isAuthenticated()
                && auth.getPrincipal() instanceof CustomUserDetails u) ? u.getUserId() : null;
        return questionService.getById(questionId, userId);
    }

    /** A logged-in student contributes a new question; goes in as PENDING for admin review. */
    @PostMapping("/questions")
    @PreAuthorize("hasRole('STUDENT')")
    public ResponseEntity<QuestionResponse> submitQuestion(
            @Valid @RequestBody QuestionRequest request,
            @AuthenticationPrincipal CustomUserDetails currentUser) {
        QuestionResponse created = questionService.submitQuestion(request, currentUser.getUserId());
        return ResponseEntity.status(HttpStatus.CREATED).body(created);
    }
}

