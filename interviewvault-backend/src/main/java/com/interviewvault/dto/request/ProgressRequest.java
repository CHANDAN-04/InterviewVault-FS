package com.interviewvault.dto.request;

import com.interviewvault.entity.ProgressStatus;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ProgressRequest {

    @NotNull(message = "questionId is required")
    private Long questionId;

    @NotNull(message = "status is required")
    private ProgressStatus status;
}
