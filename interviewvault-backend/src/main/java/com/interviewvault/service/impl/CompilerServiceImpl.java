package com.interviewvault.service.impl;

import com.interviewvault.dto.request.OnlineCompilerRequest;
import com.interviewvault.dto.request.RunCodeRequest;
import com.interviewvault.dto.response.OnlineCompilerResponse;
import com.interviewvault.dto.response.RunCodeResponse;
import com.interviewvault.exception.BadRequestException;
import com.interviewvault.exception.ResourceNotFoundException;
import com.interviewvault.repository.QuestionRepository;
import com.interviewvault.service.CompilerService;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.web.client.HttpStatusCodeException;
import org.springframework.web.client.RestTemplate;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.util.Map;

@Service
@RequiredArgsConstructor
public class CompilerServiceImpl implements CompilerService {

        private static final Logger logger = LoggerFactory.getLogger(CompilerServiceImpl.class);

    private final RestTemplate restTemplate;
    private final QuestionRepository questionRepository;

    @Value("${compiler.api.base-url}")
    private String baseUrl;

    @Value("${compiler.api.run-endpoint}")
    private String runEndpoint;

    @Value("${compiler.api.key}")
    private String apiKey;

    private static final Map<String, String> COMPILER_MAP = Map.of(
            "python", "python-3.14",
            "java", "openjdk-25",
            "c", "gcc-15",
            "cpp", "g++-15"
    );

    @Override
        public RunCodeResponse runCode(RunCodeRequest request) {

        questionRepository.findById(request.getQuestionId())
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Question not found : " + request.getQuestionId()));

        return execute(
                request.getLanguage(),
                request.getSourceCode(),
                request.getStdin()
        );
    }

    @Override
    public RunCodeResponse execute(
            String language,
            String sourceCode,
            String stdin) {

                String normalizedLanguage = language == null ? "" : language.trim().toLowerCase();
                String compiler = COMPILER_MAP.get(normalizedLanguage);

        if (compiler == null) {
            throw new BadRequestException(
                    "Unsupported language : " + language);
        }

                RunCodeResponse primaryResult = executeWithCompiler(compiler, sourceCode, stdin);

                if ("python".equals(normalizedLanguage)
                                && isGenericInternalExecutionError(primaryResult.getStderr())) {
                        RunCodeResponse retry313 = executeWithCompiler("python-3.13", sourceCode, stdin);
                        if (!isGenericInternalExecutionError(retry313.getStderr())) {
                                return retry313;
                        }

                        RunCodeResponse retry312 = executeWithCompiler("python-3.12", sourceCode, stdin);
                        if (!isGenericInternalExecutionError(retry312.getStderr())) {
                                return retry312;
                        }
                }

                return primaryResult;
        }

        private RunCodeResponse executeWithCompiler(String compiler, String sourceCode, String stdin) {

        OnlineCompilerRequest request = OnlineCompilerRequest.builder()
                .compiler(compiler)
                .code(sourceCode)
                .input(stdin == null ? "" : stdin)
                .build();

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        // OnlineCompiler expects the raw API key.
        headers.set("Authorization", apiKey);

        HttpEntity<OnlineCompilerRequest> entity =
                new HttpEntity<>(request, headers);

        try {

            ResponseEntity<OnlineCompilerResponse> response =
                    restTemplate.exchange(
                            baseUrl + runEndpoint,
                            HttpMethod.POST,
                            entity,
                            OnlineCompilerResponse.class
                    );

            OnlineCompilerResponse body = response.getBody();

            if (body == null) {
                throw new BadRequestException("Compiler returned empty response.");
            }

            Integer executionTime = null;

            if (body.getTime() != null && !body.getTime().isBlank()) {
                executionTime = (int) (Double.parseDouble(body.getTime()) * 1000);
            }

            Integer memoryUsed = null;

            if (body.getMemory() != null && !body.getMemory().isBlank()) {
                memoryUsed = Integer.parseInt(body.getMemory());
            }

            return RunCodeResponse.builder()
                    .status(
                            "success".equalsIgnoreCase(body.getStatus())
                                    ? "SUCCESS"
                                    : "ERROR")
                    .stdout(body.getOutput())
                    .stderr(body.getError())
                    .exitCode(body.getExitCode())
                    .signal(body.getSignal())
                    .executionTime(executionTime)
                    .memoryUsed(memoryUsed)
                    .build();

        } catch (HttpStatusCodeException ex) {

            String rawBody = ex.getResponseBodyAsString();
            logger.error("OnlineCompiler API error status={} body={}", ex.getStatusCode(), rawBody, ex);

            return RunCodeResponse.builder()
                    .status("ERROR")
                    .stderr(rawBody == null || rawBody.isBlank()
                            ? "Compiler service unavailable: " + ex.getMessage()
                            : rawBody)
                    .build();

        } catch (Exception ex) {
            logger.error("OnlineCompiler API call failed", ex);

            return RunCodeResponse.builder()
                    .status("ERROR")
                    .stderr("Compiler service unavailable: " + ex.getMessage())
                    .build();
        }
    }

        private static boolean isGenericInternalExecutionError(String stderr) {
                return stderr != null
                                && stderr.trim().equalsIgnoreCase("Internal error: code execution failed");
        }
}