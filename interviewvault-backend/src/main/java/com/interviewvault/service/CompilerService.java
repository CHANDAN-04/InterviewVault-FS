package com.interviewvault.service;

import com.interviewvault.dto.request.RunCodeRequest;
import com.interviewvault.dto.response.RunCodeResponse;

public interface CompilerService {

    /**
     * Executes the complete Run Code flow.
     *
     * Flow:
     * 1. Validate question exists.
      * 2. Validate language.
      * 3. Call OnlineCompiler Sync API.
      * 4. Return execution result.
     */
    RunCodeResponse runCode(RunCodeRequest request);

    /**
     * Low-level OnlineCompiler execution.
     *
     * Used by:
     * - CompilerService.runCode()
     * - SubmissionService.submit()
     */
    RunCodeResponse execute(
            String language,
            String sourceCode,
            String stdin
    );

}