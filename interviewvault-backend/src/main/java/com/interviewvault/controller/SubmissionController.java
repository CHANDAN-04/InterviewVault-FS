package com.interviewvault.controller;

import com.interviewvault.dto.request.SubmitCodeRequest;
import com.interviewvault.dto.response.SubmissionResponse;
import com.interviewvault.security.CustomUserDetails;
import com.interviewvault.service.SubmissionService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/submissions")
@RequiredArgsConstructor
public class SubmissionController {

    private final SubmissionService submissionService;

    @PostMapping("/submit")
    public ResponseEntity<SubmissionResponse> submit(
            @Valid @RequestBody SubmitCodeRequest request,
            @AuthenticationPrincipal CustomUserDetails currentUser) {

        SubmissionResponse response =
                submissionService.submit(currentUser.getUserId(), request);

        return ResponseEntity.status(HttpStatus.CREATED)
                .body(response);
    }
}