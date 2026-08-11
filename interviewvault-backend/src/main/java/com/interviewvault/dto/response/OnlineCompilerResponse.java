package com.interviewvault.dto.response;

import com.fasterxml.jackson.annotation.JsonProperty;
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
public class OnlineCompilerResponse {

    private String output;

    private String error;

    private String status;

    @JsonProperty("exit_code")
    private Integer exitCode;

    private Integer signal;

    private String time;

    private String total;

    private String memory;

}