package com.interviewvault.service.impl;

import com.interviewvault.dto.request.QuestionRequest;
import com.interviewvault.dto.response.QuestionResponse;
import com.interviewvault.dto.response.QuestionSummaryResponse;
import com.interviewvault.entity.*;
import com.interviewvault.exception.DuplicateResourceException;
import com.interviewvault.exception.ResourceNotFoundException;
import com.interviewvault.mapper.QuestionMapper;
import com.interviewvault.repository.*;
import com.interviewvault.service.QuestionService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class QuestionServiceImpl implements QuestionService {

    private final QuestionRepository questionRepository;
    private final CompanyRepository companyRepository;
    private final TopicRepository topicRepository;
    private final UserRepository userRepository;
    private final CompanyQuestionRepository companyQuestionRepository;
    private final UserProgressRepository progressRepository;
    private final QuestionMapper questionMapper;

    @Override
    @Transactional(readOnly = true)
    public List<QuestionSummaryResponse> getAllApproved(Long userId) {
        List<QuestionSummaryResponse> list = new ArrayList<>(
            questionRepository.findAll(
                Specification.where(QuestionSpecification.hasStatus(QuestionStatus.APPROVED))
            ).stream().map(questionMapper::toSummary).toList()
        );
        Collections.shuffle(list);
        return annotateWithUserProgress(list, userId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<QuestionSummaryResponse> getApprovedByCompany(Long companyId, Long topicId, Difficulty difficulty, Long userId) {
        Specification<Question> spec = Specification
                .where(QuestionSpecification.hasStatus(QuestionStatus.APPROVED))
                .and(QuestionSpecification.hasCompany(companyId))
                .and(QuestionSpecification.hasTopic(topicId))
                .and(QuestionSpecification.hasDifficulty(difficulty));

        List<QuestionSummaryResponse> results = questionRepository.findAll(spec).stream()
                .map(questionMapper::toSummary)
                .toList();
        return annotateWithUserProgress(results, userId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<QuestionSummaryResponse> getApprovedByTopic(Long topicId, Difficulty difficulty, Long userId) {
        Specification<Question> spec = Specification
                .where(QuestionSpecification.hasStatus(QuestionStatus.APPROVED))
                .and(QuestionSpecification.hasTopic(topicId))
                .and(QuestionSpecification.hasDifficulty(difficulty));

        List<QuestionSummaryResponse> results = questionRepository.findAll(spec).stream()
                .map(questionMapper::toSummary)
                .toList();
        return annotateWithUserProgress(results, userId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<QuestionSummaryResponse> search(String keyword, boolean startsWith, Long userId) {
        Specification<Question> spec = Specification
                .where(QuestionSpecification.hasStatus(QuestionStatus.APPROVED))
                .and(startsWith
                        ? QuestionSpecification.titleOrCompanyStartsWith(keyword)
                        : QuestionSpecification.titleOrCompanyContains(keyword));

        List<QuestionSummaryResponse> results = questionRepository.findAll(spec).stream()
                .map(questionMapper::toSummary)
                .toList();
        return annotateWithUserProgress(results, userId);
    }

    @Override
    @Transactional(readOnly = true)
    public QuestionResponse getById(Long questionId, Long userId) {
        QuestionResponse response = questionMapper.toResponse(findOrThrow(questionId));
        if (userId != null) {
            progressRepository
                    .findByUser_UserIdAndQuestion_QuestionId(userId, questionId)
                    .ifPresent(up -> response.setUserStatus(up.getStatus()));
        }
        return response;
    }

    @Override
    @Transactional
    public QuestionResponse submitQuestion(QuestionRequest request, Long studentId) {
        if (request.getCompanyId() == null) {
            throw new com.interviewvault.exception.BadRequestException(
                    "companyId is required when submitting a new question");
        }
        Topic topic = findTopicOrThrow(request.getTopicId());
        Company company = findCompanyOrThrow(request.getCompanyId());
        User submitter = userRepository.findById(studentId)
                .orElseThrow(() -> new ResourceNotFoundException("User not found with id: " + studentId));

        Question question = Question.builder()
                .title(request.getTitle())
                .topic(topic)
                .difficulty(request.getDifficulty())
                .description(request.getDescription())
                .inputFormat(request.getInputFormat())
                .outputFormat(request.getOutputFormat())
                .constraints(request.getConstraints())
                .solutionText(request.getSolutionText())
                .externalLink(request.getExternalLink())
                .status(QuestionStatus.PENDING)
                .submittedBy(submitter)
                .build();

        Question saved = questionRepository.save(question);
        linkCompanyInternal(saved, company);

        return questionMapper.toResponse(saved);
    }

    @Override
    @Transactional
    public QuestionResponse createDirectly(QuestionRequest request, Long adminId) {
        if (request.getCompanyId() == null) {
            throw new com.interviewvault.exception.BadRequestException(
                    "companyId is required when creating a question");
        }
        Topic topic = findTopicOrThrow(request.getTopicId());
        Company company = findCompanyOrThrow(request.getCompanyId());
        User admin = userRepository.findById(adminId)
                .orElseThrow(() -> new ResourceNotFoundException("Admin user not found with id: " + adminId));

        Question question = Question.builder()
                .title(request.getTitle())
                .topic(topic)
                .difficulty(request.getDifficulty())
                .description(request.getDescription())
                .inputFormat(request.getInputFormat())
                .outputFormat(request.getOutputFormat())
                .constraints(request.getConstraints())
                .solutionText(request.getSolutionText())
                .externalLink(request.getExternalLink())
                .status(QuestionStatus.APPROVED)   // admin-authored -> skips the review queue entirely
                .submittedBy(admin)
                .approvedBy(admin)
                .build();

        Question saved = questionRepository.save(question);
        linkCompanyInternal(saved, company);

        return questionMapper.toResponse(saved);
    }

    @Override
    @Transactional(readOnly = true)
    public List<QuestionResponse> getPending() {
        return questionRepository.findByStatus(QuestionStatus.PENDING).stream()
                .map(questionMapper::toResponse)
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<QuestionResponse> getAllForAdmin() {
        return questionRepository.findAll().stream()
                .map(questionMapper::toResponse)
                .toList();
    }

    @Override
    @Transactional
    public QuestionResponse approve(Long questionId, Long adminId) {
        Question question = findOrThrow(questionId);
        User admin = userRepository.findById(adminId)
                .orElseThrow(() -> new ResourceNotFoundException("Admin user not found with id: " + adminId));

        // FR-10: basic duplicate guard - block approval if an already-approved
        // question with the same title exists for any of this question's companies.
        for (CompanyQuestion link : question.getCompanyLinks()) {
            if (isDuplicate(question.getTitle(), link.getCompany().getCompanyId())) {
                throw new DuplicateResourceException(
                        "A similar question already exists for company '" + link.getCompany().getName() +
                        "'. Please verify before approving.");
            }
        }

        question.approve(admin);
        return questionMapper.toResponse(questionRepository.save(question));
    }

    @Override
    @Transactional
    public QuestionResponse reject(Long questionId, Long adminId, String reason) {
        Question question = findOrThrow(questionId);
        User admin = userRepository.findById(adminId)
                .orElseThrow(() -> new ResourceNotFoundException("Admin user not found with id: " + adminId));
        question.reject(admin);
        // 'reason' is accepted for audit/notification purposes; persisting it would
        // only require one extra column (rejection_reason) - omitted here for MVP brevity.
        return questionMapper.toResponse(questionRepository.save(question));
    }

    @Override
    @Transactional
    public QuestionResponse update(Long questionId, QuestionRequest request) {
        Question question = findOrThrow(questionId);
        Topic topic = findTopicOrThrow(request.getTopicId());

        question.setTitle(request.getTitle());
        question.setTopic(topic);
        question.setDifficulty(request.getDifficulty());
        question.setDescription(request.getDescription());
        question.setInputFormat(request.getInputFormat());
        question.setOutputFormat(request.getOutputFormat());
        question.setConstraints(request.getConstraints());
        question.setSolutionText(request.getSolutionText());
        question.setExternalLink(request.getExternalLink());

        // Handle company link update if companyId is provided
        if (request.getCompanyId() != null) {
            // Remove all existing company links for this question
            List<CompanyQuestion> existingLinks = companyQuestionRepository.findByQuestion_QuestionId(questionId);
            companyQuestionRepository.deleteAll(existingLinks);
            question.getCompanyLinks().clear();

            // Link the new company
            Company company = findCompanyOrThrow(request.getCompanyId());
            linkCompanyInternal(question, company);
        }

        return questionMapper.toResponse(questionRepository.save(question));
    }

    @Override
    @Transactional
    public void delete(Long questionId) {
        Question question = findOrThrow(questionId);
        questionRepository.delete(question);
    }

    @Override
    @Transactional
    public QuestionResponse linkCompany(Long questionId, Long companyId) {
        Question question = findOrThrow(questionId);
        Company company = findCompanyOrThrow(companyId);
        linkCompanyInternal(question, company);
        return questionMapper.toResponse(question);
    }

    @Override
    public boolean isDuplicate(String title, Long companyId) {
        return questionRepository.existsByTitleAndCompany(title, companyId);
    }

    // ---------- internal helpers ----------

    private void linkCompanyInternal(Question question, Company company) {
        boolean alreadyLinked = companyQuestionRepository
                .existsByCompany_CompanyIdAndQuestion_QuestionId(company.getCompanyId(), question.getQuestionId());
        if (!alreadyLinked) {
            CompanyQuestion link = CompanyQuestion.builder()
                    .company(company)
                    .question(question)
                    .build();
            companyQuestionRepository.save(link);
            question.getCompanyLinks().add(link);
        }
    }

    private Question findOrThrow(Long questionId) {
        return questionRepository.findById(questionId)
                .orElseThrow(() -> new ResourceNotFoundException("Question not found with id: " + questionId));
    }

    private Topic findTopicOrThrow(Long topicId) {
        return topicRepository.findById(topicId)
                .orElseThrow(() -> new ResourceNotFoundException("Topic not found with id: " + topicId));
    }

    private Company findCompanyOrThrow(Long companyId) {
        return companyRepository.findById(companyId)
                .orElseThrow(() -> new ResourceNotFoundException("Company not found with id: " + companyId));
    }

    /**
     * One extra query to bulk-fetch the current user's progress for all question IDs in the list,
     * then stamps each QuestionSummaryResponse with userStatus.
     * Since progress is tracked per (user, question) — not per company — "Two Sum" marked SOLVED
     * will show as SOLVED under every company that has it.
     */
    private List<QuestionSummaryResponse> annotateWithUserProgress(
            List<QuestionSummaryResponse> summaries, Long userId) {
        if (userId == null || summaries.isEmpty()) {
            return summaries;
        }
        List<Long> ids = summaries.stream().map(QuestionSummaryResponse::getQuestionId).toList();
        Map<Long, ProgressStatus> statusMap = progressRepository
                .findWithQuestionByUserIdAndQuestionIdIn(userId, ids)
                .stream()
                .collect(Collectors.toMap(
                        up -> up.getQuestion().getQuestionId(),
                        UserProgress::getStatus
                ));
        // summaries are already mutable (Lombok @Setter); safe to stamp in-place
        summaries.forEach(s -> s.setUserStatus(statusMap.get(s.getQuestionId())));
        return summaries;
    }
}
