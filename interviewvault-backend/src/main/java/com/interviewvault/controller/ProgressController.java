package com.interviewvault.controller;

import com.interviewvault.dto.request.ProgressRequest;
import com.interviewvault.dto.response.ProgressResponse;
import com.interviewvault.dto.response.ProgressSummaryResponse;
import com.interviewvault.security.CustomUserDetails;
import com.interviewvault.service.ProgressService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * All endpoints require an authenticated user.
 * The user's ID is always obtained from the authenticated JWT principal,
 * ensuring users can only access or modify their own progress.
 */
@RestController
@RequestMapping("/api/progress")
@RequiredArgsConstructor
public class ProgressController {

    private final ProgressService progressService;

    /**
     * Mark or update the progress status of a question.
     */
    @PostMapping
    public ResponseEntity<ProgressResponse> markStatus(
            @Valid @RequestBody ProgressRequest request,
            @AuthenticationPrincipal CustomUserDetails currentUser) {

        ProgressResponse response = progressService.markStatus(
                currentUser.getUserId(),
                request
        );

        return ResponseEntity.ok(response);
    }

    /**
     * Get progress for all questions attempted by the current user.
     */
    @GetMapping("/me")
    public ResponseEntity<List<ProgressResponse>> myProgress(
            @AuthenticationPrincipal CustomUserDetails currentUser) {

        List<ProgressResponse> response = progressService.getProgressByUser(
                currentUser.getUserId()
        );

        return ResponseEntity.ok(response);
    }

    /**
     * Get progress summary for the current user.
     */
    @GetMapping("/me/summary")
    public ResponseEntity<ProgressSummaryResponse> mySummary(
            @AuthenticationPrincipal CustomUserDetails currentUser) {

        ProgressSummaryResponse response = progressService.getSummary(
                currentUser.getUserId()
        );

        return ResponseEntity.ok(response);
    }

    /**
     * Remove progress for a specific question.
     */
    @DeleteMapping("/{questionId}")
    public ResponseEntity<Void> removeProgress(
            @PathVariable Long questionId,
            @AuthenticationPrincipal CustomUserDetails currentUser) {

        progressService.removeProgress(
                currentUser.getUserId(),
                questionId
        );

        return ResponseEntity.noContent().build();
    }
}