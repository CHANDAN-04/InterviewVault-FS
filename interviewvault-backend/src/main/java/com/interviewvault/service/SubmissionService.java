package com.interviewvault.service;

import com.interviewvault.dto.request.SubmitCodeRequest;
import com.interviewvault.dto.response.SubmissionResponse;

public interface SubmissionService {

    /**
     * Submit the solution for evaluation.
     *
     * Flow:
     * 1. Validate question.
     * 2. Load all five test cases.
     * 3. Execute code against each test case.
     * 4. Compare output.
     * 5. Save submission.
     * 6. Update progress.
     * 7. Return verdict.
     */
    SubmissionResponse submit(
            Long userId,
            SubmitCodeRequest request
    );

}