package com.interviewvault.dto.response;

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
public class RunCodeResponse {

    private String status;

    private String stdout;

    private String stderr;

    private Integer exitCode;

    private Integer signal;

    private Integer executionTime;

    private Integer memoryUsed;

    private Boolean progressUpdated;

    private String progressStatus;

}
