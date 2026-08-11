package com.interviewvault.service;

import com.interviewvault.dto.request.QuestionRequest;
import com.interviewvault.dto.response.QuestionResponse;
import com.interviewvault.dto.response.QuestionSummaryResponse;
import com.interviewvault.entity.Difficulty;

import java.util.List;

public interface QuestionService {

    /** Dashboard: all approved questions across all topics/companies, in shuffled order. */
    List<QuestionSummaryResponse> getAllApproved(Long userId);

    /** Public browse: approved questions for a company, optionally filtered by topic/difficulty. */
    List<QuestionSummaryResponse> getApprovedByCompany(Long companyId, Long topicId, Difficulty difficulty, Long userId);

    /** Public browse: approved questions for a topic, optionally filtered by difficulty. */
    List<QuestionSummaryResponse> getApprovedByTopic(Long topicId, Difficulty difficulty, Long userId);

    /** Global search across approved questions by title or company name. */
    List<QuestionSummaryResponse> search(String keyword, boolean startsWith, Long userId);

    QuestionResponse getById(Long questionId, Long userId);

    /** Student submission -> stored with status PENDING. */
    QuestionResponse submitQuestion(QuestionRequest request, Long studentId);

    /** Admin authoring a question directly -> stored as APPROVED immediately, no review queue. */
    QuestionResponse createDirectly(QuestionRequest request, Long adminId);

    /** Admin: list of questions awaiting review. */
    List<QuestionResponse> getPending();

    /** Admin: every question regardless of status, for direct management. */
    List<QuestionResponse> getAllForAdmin();

    /** Admin: approve a pending question (runs the duplicate check first). */
    QuestionResponse approve(Long questionId, Long adminId);

    /** Admin: reject a pending question with an optional reason. */
    QuestionResponse reject(Long questionId, Long adminId, String reason);

    /** Admin: direct edit of any question - no approval workflow needed. */
    QuestionResponse update(Long questionId, QuestionRequest request);

    /** Admin: remove a question entirely. */
    void delete(Long questionId);

    /** Admin: link an already-approved question to another company that also asks it. */
    QuestionResponse linkCompany(Long questionId, Long companyId);

    boolean isDuplicate(String title, Long companyId);
}
