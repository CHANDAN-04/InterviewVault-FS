package com.interviewvault.service.impl;

import com.interviewvault.dto.request.ProgressRequest;
import com.interviewvault.dto.response.ProgressResponse;
import com.interviewvault.dto.response.ProgressSummaryResponse;
import com.interviewvault.entity.Difficulty;
import com.interviewvault.entity.ProgressStatus;
import com.interviewvault.entity.Question;
import com.interviewvault.entity.User;
import com.interviewvault.entity.UserProgress;
import com.interviewvault.exception.ResourceNotFoundException;
import com.interviewvault.repository.QuestionRepository;
import com.interviewvault.repository.UserProgressRepository;
import com.interviewvault.repository.UserRepository;
import com.interviewvault.service.ProgressService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ProgressServiceImpl implements ProgressService {

    private final UserProgressRepository progressRepository;
    private final UserRepository userRepository;
    private final QuestionRepository questionRepository;

    @Override
    @Transactional
    public ProgressResponse markStatus(Long userId, ProgressRequest request) {

        UserProgress progress = progressRepository
                .findByUser_UserIdAndQuestion_QuestionId(
                        userId,
                        request.getQuestionId()
                )
                .orElse(null);

        if (progress == null) {

            User user = userRepository.findById(userId)
                    .orElseThrow(() ->
                            new ResourceNotFoundException(
                                    "User not found: " + userId));

            Question question = questionRepository.findById(request.getQuestionId())
                    .orElseThrow(() ->
                            new ResourceNotFoundException(
                                    "Question not found: " + request.getQuestionId()));

            progress = UserProgress.builder()
                    .user(user)
                    .question(question)
                    .status(request.getStatus())
                    .build();

        } else {

            // Never downgrade SOLVED -> ATTEMPTED
            if (progress.getStatus() == ProgressStatus.SOLVED &&
                    request.getStatus() == ProgressStatus.ATTEMPTED) {

                return map(progress);
            }

            progress.setStatus(request.getStatus());
        }

        progress = progressRepository.save(progress);

        return map(progress);
    }

    @Override
    @Transactional(readOnly = true)
    public List<ProgressResponse> getProgressByUser(Long userId) {

        return progressRepository
                .findByUser_UserIdOrderByUpdatedAtDesc(userId)
                .stream()
                .map(this::map)
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public ProgressSummaryResponse getSummary(Long userId) {

        return ProgressSummaryResponse.builder()

                .totalAttempted(
                        progressRepository.countByUser_UserIdAndStatus(
                                userId,
                                ProgressStatus.ATTEMPTED))

                .totalSolved(
                        progressRepository.countByUser_UserIdAndStatus(
                                userId,
                                ProgressStatus.SOLVED))

                .totalBookmarked(
                        progressRepository.countByUser_UserIdAndStatus(
                                userId,
                                ProgressStatus.BOOKMARKED))

                .easySolved(
                        progressRepository.countByUser_UserIdAndStatusAndDifficulty(
                                userId,
                                ProgressStatus.SOLVED,
                                Difficulty.EASY))

                .mediumSolved(
                        progressRepository.countByUser_UserIdAndStatusAndDifficulty(
                                userId,
                                ProgressStatus.SOLVED,
                                Difficulty.MEDIUM))

                .hardSolved(
                        progressRepository.countByUser_UserIdAndStatusAndDifficulty(
                                userId,
                                ProgressStatus.SOLVED,
                                Difficulty.HARD))

                .build();
    }

    @Override
    @Transactional
    public void removeProgress(Long userId, Long questionId) {

        progressRepository.deleteByUser_UserIdAndQuestion_QuestionId(
                userId,
                questionId
        );
    }

    private ProgressResponse map(UserProgress progress) {

        return ProgressResponse.builder()
                .progressId(progress.getProgressId())
                .questionId(progress.getQuestion().getQuestionId())
                .questionTitle(progress.getQuestion().getTitle())
                .topicName(progress.getQuestion().getTopic().getName())
                .difficulty(progress.getQuestion().getDifficulty())
                .status(progress.getStatus())
                .updatedAt(progress.getUpdatedAt())
                .build();
    }
}