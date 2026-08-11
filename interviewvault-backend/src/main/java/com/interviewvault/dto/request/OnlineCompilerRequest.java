package com.interviewvault.dto.request;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class OnlineCompilerRequest {

    /**
     * OnlineCompiler compiler key.
     * Example:
     * python-3.14
     * openjdk-25
     * gcc-15
     * g++-15
     */
    private String compiler;

    /**
     * Source code.
     */
    private String code;

    /**
     * Standard input.
     */
    private String input;

}