package com.interviewvault.repository;

import com.interviewvault.entity.CodeSubmission;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface CodeSubmissionRepository extends JpaRepository<CodeSubmission, Long> {

    /** All submissions by a user, newest first. Used for submission history page. */
    List<CodeSubmission> findByUser_UserId(Long userId);

    /** All submissions for a question across all users. Used for admin stats. */
    List<CodeSubmission> findByQuestion_QuestionId(Long questionId);

    /** All submissions by a user for a specific question, newest first. */
    List<CodeSubmission> findByUser_UserIdAndQuestion_QuestionIdOrderBySubmittedAtDesc(
            Long userId, Long questionId);

    /** Latest submission for a user on a question (for "Load last code" feature). */
    Optional<CodeSubmission> findTopByUser_UserIdAndQuestion_QuestionIdOrderBySubmittedAtDesc(
            Long userId, Long questionId);

    /** Total number of submissions a user has made (for profile stats). */
    long countByUser_UserId(Long userId);

    /** Total number of submissions made for a question (for question stats). */
    long countByQuestion_QuestionId(Long questionId);
}
