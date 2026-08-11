package com.interviewvault.repository;

import com.interviewvault.entity.TestCase;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

public interface TestCaseRepository extends JpaRepository<TestCase, Long> {

    /** All test cases for a question, ordered 1 → 5. Used during submission to run all tests. */
    List<TestCase> findByQuestion_QuestionIdOrderByDisplayOrder(Long questionId);

    /** Only the 2 public test cases (is_public = true), ordered by display_order. Student-facing. */
    List<TestCase> findByQuestion_QuestionIdAndIsPublicTrueOrderByDisplayOrder(Long questionId);

    /** Quick existence check before running submission logic. */
    boolean existsByQuestion_QuestionId(Long questionId);

    /** Used by validation to enforce exactly 5 test cases per question. */
    long countByQuestion_QuestionId(Long questionId);

    /** Cascade delete when a question's test cases are removed by an admin. */
    @Modifying
    @Transactional
    void deleteByQuestion_QuestionId(Long questionId);
    boolean existsByQuestion_QuestionIdAndDisplayOrder(
            Long questionId,
            Integer displayOrder);

    long countByQuestion_QuestionIdAndIsPublicTrue(
            Long questionId);
}
