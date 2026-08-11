package com.interviewvault.repository;

import com.interviewvault.entity.Difficulty;
import com.interviewvault.entity.UserProgress;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface UserProgressRepository extends JpaRepository<UserProgress, Long> {

    /** All progress for a user, newest first (for activity feed). */
    List<UserProgress> findByUser_UserIdOrderByUpdatedAtDesc(Long userId);

    Optional<UserProgress> findByUser_UserIdAndQuestion_QuestionId(Long userId, Long questionId);

    /** Bulk lookup for annotating question lists with the current user's progress status. */
    @Query("SELECT up FROM UserProgress up JOIN FETCH up.question " +
           "WHERE up.user.userId = :userId AND up.question.questionId IN :questionIds")
    List<UserProgress> findWithQuestionByUserIdAndQuestionIdIn(
            @Param("userId") Long userId,
            @Param("questionIds") List<Long> questionIds);

    void deleteByUser_UserIdAndQuestion_QuestionId(Long userId, Long questionId);

    long countByUser_UserIdAndStatus(Long userId, com.interviewvault.entity.ProgressStatus status);

    @Query("SELECT COUNT(up) FROM UserProgress up " +
           "WHERE up.user.userId = :userId " +
           "AND up.status = :status " +
           "AND up.question.difficulty = :difficulty")
    long countByUser_UserIdAndStatusAndDifficulty(
            @Param("userId") Long userId,
            @Param("status") com.interviewvault.entity.ProgressStatus status,
            @Param("difficulty") Difficulty difficulty);
}
