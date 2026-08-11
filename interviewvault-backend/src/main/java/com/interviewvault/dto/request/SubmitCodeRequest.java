package com.interviewvault.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
public class SubmitCodeRequest {

    @NotBlank(message = "language is required")
    private String language;

    @NotBlank(message = "sourceCode is required")
    private String sourceCode;

    @NotNull(message = "questionId is required")
    private Long questionId;

    private String stdin;
}
