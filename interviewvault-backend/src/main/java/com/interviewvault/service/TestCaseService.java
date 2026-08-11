package com.interviewvault.service;

import com.interviewvault.dto.request.TestCaseRequest;
import com.interviewvault.dto.response.TestCaseResponse;
import com.interviewvault.entity.TestCase;

import java.util.List;

public interface TestCaseService {

    /**
     * Returns only public test cases.
     */
    List<TestCaseResponse> getPublicTestCases(Long questionId);

    /**
     * Returns all public + hidden test cases.
     */
    List<TestCase> getAllTestCases(Long questionId);

    /**
     * Ensures every coding question has exactly
     * 5 test cases (2 public + 3 hidden).
     */
    void validateTestCaseCount(Long questionId);

    /**
     * Admin only.
     */
    TestCaseResponse addTestCase(
            Long questionId,
            TestCaseRequest request
    );

    /**
     * Admin only.
     */
    void deleteTestCase(
            Long questionId,
            Long testCaseId
    );

}