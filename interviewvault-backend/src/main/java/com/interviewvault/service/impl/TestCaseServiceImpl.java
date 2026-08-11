package com.interviewvault.service.impl;

import com.interviewvault.dto.request.TestCaseRequest;
import com.interviewvault.dto.response.TestCaseResponse;
import com.interviewvault.entity.Question;
import com.interviewvault.entity.TestCase;
import com.interviewvault.exception.BadRequestException;
import com.interviewvault.exception.ResourceNotFoundException;
import com.interviewvault.repository.QuestionRepository;
import com.interviewvault.repository.TestCaseRepository;
import com.interviewvault.service.TestCaseService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class TestCaseServiceImpl implements TestCaseService {

    private static final int REQUIRED_TEST_CASES = 5;
    private static final int MAX_PUBLIC_TEST_CASES = 2;

    private final TestCaseRepository testCaseRepository;
    private final QuestionRepository questionRepository;

    @Override
    @Transactional(readOnly = true)
    public List<TestCaseResponse> getPublicTestCases(Long questionId) {

        validateQuestionExists(questionId);

        return testCaseRepository
                .findByQuestion_QuestionIdAndIsPublicTrueOrderByDisplayOrder(questionId)
                .stream()
                .map(this::toResponse)
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<TestCase> getAllTestCases(Long questionId) {

        validateQuestionExists(questionId);

        return testCaseRepository
                .findByQuestion_QuestionIdOrderByDisplayOrder(questionId);
    }

    @Override
    @Transactional(readOnly = true)
    public void validateTestCaseCount(Long questionId) {

        long count = testCaseRepository.countByQuestion_QuestionId(questionId);

        if (count != REQUIRED_TEST_CASES) {
            throw new BadRequestException(
                    "Question " + questionId +
                            " must have exactly " + REQUIRED_TEST_CASES +
                            " test cases (2 public + 3 hidden). Found: " + count
            );
        }
    }

    @Override
    @Transactional
    public TestCaseResponse addTestCase(Long questionId, TestCaseRequest request) {

        Question question = questionRepository.findById(questionId)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Question not found: " + questionId));

        long totalCount = testCaseRepository.countByQuestion_QuestionId(questionId);

        if (totalCount >= REQUIRED_TEST_CASES) {
            throw new BadRequestException(
                    "Question already has " + REQUIRED_TEST_CASES +
                            " test cases. Delete one before adding another."
            );
        }

        if (request.getDisplayOrder() < 1 ||
                request.getDisplayOrder() > REQUIRED_TEST_CASES) {

            throw new BadRequestException(
                    "Display order must be between 1 and " + REQUIRED_TEST_CASES
            );
        }

        boolean displayOrderExists =
                testCaseRepository.existsByQuestion_QuestionIdAndDisplayOrder(
                        questionId,
                        request.getDisplayOrder()
                );

        if (displayOrderExists) {
            throw new BadRequestException(
                    "Display order " + request.getDisplayOrder() +
                            " already exists for this question."
            );
        }

        if (Boolean.TRUE.equals(request.getIsPublic())) {

            long publicCount =
                    testCaseRepository.countByQuestion_QuestionIdAndIsPublicTrue(
                            questionId
                    );

            if (publicCount >= MAX_PUBLIC_TEST_CASES) {
                throw new BadRequestException(
                        "A question can have only " +
                                MAX_PUBLIC_TEST_CASES +
                                " public test cases."
                );
            }
        }

        TestCase testCase = TestCase.builder()
                .question(question)
                .inputData(request.getInputData())
                .expectedOutput(request.getExpectedOutput())
                .isPublic(request.getIsPublic())
                .displayOrder(request.getDisplayOrder())
                .explanation(request.getExplanation())
                .build();

        return toResponse(testCaseRepository.save(testCase));
    }

    @Override
    @Transactional
    public void deleteTestCase(Long questionId, Long testCaseId) {

        TestCase testCase = testCaseRepository.findById(testCaseId)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Test case not found: " + testCaseId));

        if (!testCase.getQuestion().getQuestionId().equals(questionId)) {
            throw new BadRequestException(
                    "Test case " + testCaseId +
                            " does not belong to question " + questionId
            );
        }

        testCaseRepository.delete(testCase);
    }

    private void validateQuestionExists(Long questionId) {

        if (!questionRepository.existsById(questionId)) {
            throw new ResourceNotFoundException(
                    "Question not found: " + questionId
            );
        }
    }

    private TestCaseResponse toResponse(TestCase testCase) {

        return TestCaseResponse.builder()
                .testCaseId(testCase.getTestCaseId())
                .displayOrder(testCase.getDisplayOrder())
                .input(testCase.getInputData())
                .expectedOutput(testCase.getExpectedOutput())
                .explanation(testCase.getExplanation())
                .build();
    }
}