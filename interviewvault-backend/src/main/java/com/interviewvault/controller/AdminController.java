package com.interviewvault.controller;

import com.interviewvault.dto.request.CompanyRequest;
import com.interviewvault.dto.request.QuestionRequest;
import com.interviewvault.dto.request.RejectRequest;
import com.interviewvault.dto.request.TopicRequest;
import com.interviewvault.dto.response.CompanyResponse;
import com.interviewvault.dto.response.QuestionResponse;
import com.interviewvault.dto.response.TopicResponse;
import com.interviewvault.security.CustomUserDetails;
import com.interviewvault.service.CompanyService;
import com.interviewvault.service.QuestionService;
import com.interviewvault.service.TopicService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Every endpoint here is restricted to ADMIN via SecurityConfig's
 * ("/api/admin/**" -> hasRole("ADMIN")); @PreAuthorize is added redundantly
 * on each method as defense-in-depth in case the path-based rule ever changes.
 */
@RestController
@RequestMapping("/api/admin")
@RequiredArgsConstructor
@PreAuthorize("hasRole('ADMIN')")
public class AdminController {

    private final QuestionService questionService;
    private final CompanyService companyService;
    private final TopicService topicService;

    // ---------- Question moderation ----------

    @GetMapping("/questions")
    public List<QuestionResponse> getAllQuestions() {
        return questionService.getAllForAdmin();
    }

    /** Admin authors a question directly - status APPROVED immediately, no review queue. */
    @PostMapping("/questions")
    public ResponseEntity<QuestionResponse> createQuestion(
            @Valid @RequestBody QuestionRequest request,
            @AuthenticationPrincipal CustomUserDetails admin) {
        QuestionResponse created = questionService.createDirectly(request, admin.getUserId());
        return ResponseEntity.status(HttpStatus.CREATED).body(created);
    }

    @GetMapping("/questions/pending")
    public List<QuestionResponse> getPendingQuestions() {
        return questionService.getPending();
    }

    @PutMapping("/questions/{questionId}/approve")
    public QuestionResponse approve(
            @PathVariable Long questionId,
            @AuthenticationPrincipal CustomUserDetails admin) {
        return questionService.approve(questionId, admin.getUserId());
    }

    @PutMapping("/questions/{questionId}/reject")
    public QuestionResponse reject(
            @PathVariable Long questionId,
            @RequestBody(required = false) RejectRequest request,
            @AuthenticationPrincipal CustomUserDetails admin) {
        String reason = request != null ? request.getReason() : null;
        return questionService.reject(questionId, admin.getUserId(), reason);
    }

    // ---------- Question direct CRUD (no approval needed for admin's own edits) ----------

    @PutMapping("/questions/{questionId}")
    public QuestionResponse updateQuestion(
            @PathVariable Long questionId,
            @Valid @RequestBody QuestionRequest request) {
        return questionService.update(questionId, request);
    }

    @DeleteMapping("/questions/{questionId}")
    public ResponseEntity<Void> deleteQuestion(@PathVariable Long questionId) {
        questionService.delete(questionId);
        return ResponseEntity.noContent().build();
    }

    @PostMapping("/questions/{questionId}/link-company/{companyId}")
    public QuestionResponse linkCompany(@PathVariable Long questionId, @PathVariable Long companyId) {
        return questionService.linkCompany(questionId, companyId);
    }

    // ---------- Company CRUD ----------

    @PostMapping("/companies")
    public ResponseEntity<CompanyResponse> createCompany(@Valid @RequestBody CompanyRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(companyService.create(request));
    }

    @PutMapping("/companies/{companyId}")
    public CompanyResponse updateCompany(@PathVariable Long companyId, @Valid @RequestBody CompanyRequest request) {
        return companyService.update(companyId, request);
    }

    @DeleteMapping("/companies/{companyId}")
    public ResponseEntity<Void> deleteCompany(@PathVariable Long companyId) {
        companyService.delete(companyId);
        return ResponseEntity.noContent().build();
    }

    // ---------- Topic CRUD ----------

    @PostMapping("/topics")
    public ResponseEntity<TopicResponse> createTopic(@Valid @RequestBody TopicRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(topicService.create(request));
    }

    @PutMapping("/topics/{topicId}")
    public TopicResponse updateTopic(@PathVariable Long topicId, @Valid @RequestBody TopicRequest request) {
        return topicService.update(topicId, request);
    }

    @DeleteMapping("/topics/{topicId}")
    public ResponseEntity<Void> deleteTopic(@PathVariable Long topicId) {
        topicService.delete(topicId);
        return ResponseEntity.noContent().build();
    }
}
