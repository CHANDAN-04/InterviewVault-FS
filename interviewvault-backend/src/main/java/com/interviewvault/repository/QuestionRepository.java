package com.interviewvault.repository;

// import com.interviewvault.entity.Difficulty;
import com.interviewvault.entity.Question;
import com.interviewvault.entity.QuestionStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface QuestionRepository extends JpaRepository<Question, Long>, JpaSpecificationExecutor<Question> {

    List<Question> findByStatus(QuestionStatus status);

    /**
     * Lightweight duplicate guard used by QuestionService before an admin approves
     * a student submission: same title (case-insensitive) already linked to the
     * same company. Kept simple on purpose for the MVP - no fuzzy matching.
     */
    @Query("""
           SELECT COUNT(q) > 0 FROM Question q
           JOIN q.companyLinks cq
           WHERE cq.company.companyId = :companyId
           AND LOWER(q.title) = LOWER(:title)
           AND q.status = com.interviewvault.entity.QuestionStatus.APPROVED
           """)
    boolean existsByTitleAndCompany(@Param("title") String title, @Param("companyId") Long companyId);

    /** One-shot count of approved questions grouped by topic and difficulty for dashboard topic cards. */
    @Query("SELECT q.topic.topicId, q.difficulty, COUNT(q) FROM Question q " +
           "WHERE q.status = com.interviewvault.entity.QuestionStatus.APPROVED " +
           "GROUP BY q.topic.topicId, q.difficulty")
    List<Object[]> countApprovedGroupedByTopicAndDifficulty();
}
