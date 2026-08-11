package com.interviewvault.service.impl;

import com.interviewvault.dto.request.ProgressRequest;
import com.interviewvault.dto.request.SubmitCodeRequest;
import com.interviewvault.dto.response.ProgressResponse;
import com.interviewvault.dto.response.RunCodeResponse;
import com.interviewvault.dto.response.SubmissionResponse;
import com.interviewvault.entity.CodeSubmission;
import com.interviewvault.entity.ProgressStatus;
import com.interviewvault.entity.Question;
import com.interviewvault.entity.TestCase;
import com.interviewvault.entity.User;
import com.interviewvault.exception.ResourceNotFoundException;
import com.interviewvault.repository.CodeSubmissionRepository;
import com.interviewvault.repository.QuestionRepository;
import com.interviewvault.repository.UserRepository;
import com.interviewvault.service.CompilerService;
import com.interviewvault.service.ProgressService;
import com.interviewvault.service.SubmissionService;
import com.interviewvault.service.TestCaseService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class SubmissionServiceImpl implements SubmissionService {

    private final CodeSubmissionRepository submissionRepository;
    private final QuestionRepository questionRepository;
    private final UserRepository userRepository;
    private final TestCaseService testCaseService;
    private final CompilerService compilerService;
    private final ProgressService progressService;

    @Override
    @Transactional
    public SubmissionResponse submit(Long userId, SubmitCodeRequest request) {

        log.info("Submitting code for user {} question {} language {}", userId, request.getQuestionId(), request.getLanguage());

        try {

        Question question = questionRepository.findById(request.getQuestionId())
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Question not found: " + request.getQuestionId()));

        User user = userRepository.findById(userId)
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "User not found: " + userId));

        List<TestCase> allTests =
                testCaseService.getAllTestCases(request.getQuestionId());

        int totalTests = allTests.size();

        if (totalTests == 0) {
            submissionRepository.save(CodeSubmission.builder()
                    .user(user)
                    .question(question)
                    .language(request.getLanguage())
                    .sourceCode(request.getSourceCode())
                    .status("REJECTED")
                    .totalTests(0)
                    .passedCount(0)
                    .build());

            ProgressRequest progressRequest = new ProgressRequest();
            progressRequest.setQuestionId(question.getQuestionId());
            progressRequest.setStatus(ProgressStatus.ATTEMPTED);
            progressService.markStatus(userId, progressRequest);

            return SubmissionResponse.builder()
                    .status("REJECTED")
                    .message("No test cases available for this question")
                    .passedCount(0)
                    .totalTests(0)
                    .progressStatus(ProgressStatus.ATTEMPTED.name())
                    .build();
        }

        CodeSubmission submission = CodeSubmission.builder()
                .user(user)
                .question(question)
                .language(request.getLanguage())
                .sourceCode(request.getSourceCode())
                .status("RUNNING")
                .totalTests(totalTests)
                .build();

        submission = submissionRepository.save(submission);

        int passed = 0;
        int totalExecutionTime = 0;
        int maxMemory = 0;

        for (TestCase testCase : allTests) {

            RunCodeResponse result = compilerService.execute(
                    request.getLanguage(),
                    request.getSourceCode(),
                    testCase.getInputData()
            );

            if (!"SUCCESS".equals(result.getStatus())) {
                break;
            }

            String actual = normalise(result.getStdout());
            String expected = normalise(testCase.getExpectedOutput());

            if (actual.equals(expected)) {
                passed++;
            }

            if (result.getExecutionTime() != null) {
                totalExecutionTime += result.getExecutionTime();
            }

            if (result.getMemoryUsed() != null) {
                maxMemory = Math.max(maxMemory, result.getMemoryUsed());
            }
        }

        boolean accepted = passed == totalTests;

        submission.setStatus(accepted ? "ACCEPTED" : "REJECTED");
        submission.setPassedCount(passed);
        submission.setExecutionTime(
                totalExecutionTime > 0
                        ? totalExecutionTime / totalTests
                        : null
        );
        submission.setMemoryUsed(
                maxMemory > 0
                        ? maxMemory
                        : null
        );

        submission = submissionRepository.save(submission);

        ProgressRequest progressRequest = new ProgressRequest();
        progressRequest.setQuestionId(question.getQuestionId());
        progressRequest.setStatus(
                accepted
                        ? ProgressStatus.SOLVED
                        : ProgressStatus.ATTEMPTED
        );

        ProgressResponse progress =
                progressService.markStatus(userId, progressRequest);

            return SubmissionResponse.builder()
                .submissionId(submission.getSubmissionId())
                .status(submission.getStatus())
                .message("Passed " + passed + " / " + totalTests)
                .passedCount(passed)
                .totalTests(totalTests)
                .executionTime(submission.getExecutionTime())
                .memoryUsed(submission.getMemoryUsed())
                .progressStatus(progress.getStatus().name())
                .submittedAt(submission.getSubmittedAt())
                .build();
        } catch (Exception ex) {
            log.error("Submission failed for user {} question {}", userId, request.getQuestionId(), ex);
            throw ex;
        }
    }

    private static String normalise(String value) {
        return value == null
                ? ""
                : value.stripTrailing()
                .replace("\r\n", "\n")
                .trim();
    }
}