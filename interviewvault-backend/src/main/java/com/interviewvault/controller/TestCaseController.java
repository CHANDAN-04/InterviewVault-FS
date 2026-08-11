package com.interviewvault.controller;

import com.interviewvault.dto.request.TestCaseRequest;
import com.interviewvault.dto.response.TestCaseResponse;
import com.interviewvault.service.TestCaseService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/questions/{questionId}/test-cases")
@RequiredArgsConstructor
public class TestCaseController {

    private final TestCaseService testCaseService;

    @GetMapping
    public ResponseEntity<List<TestCaseResponse>> getPublicTestCases(
            @PathVariable Long questionId) {

        return ResponseEntity.ok(
                testCaseService.getPublicTestCases(questionId));
    }

    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<TestCaseResponse> addTestCase(
            @PathVariable Long questionId,
            @Valid @RequestBody TestCaseRequest request) {

        TestCaseResponse response =
                testCaseService.addTestCase(questionId, request);

        return ResponseEntity.status(HttpStatus.CREATED).body(response);
    }

    @DeleteMapping("/{testCaseId}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Void> deleteTestCase(
            @PathVariable Long questionId,
            @PathVariable Long testCaseId) {

        testCaseService.deleteTestCase(questionId, testCaseId);

        return ResponseEntity.noContent().build();
    }
}