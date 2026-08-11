package com.interviewvault.dto.request;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
public class TestCaseRequest {

    @NotBlank(message = "inputData is required")
    private String inputData;

    @NotBlank(message = "expectedOutput is required")
    private String expectedOutput;

    @NotNull(message = "isPublic is required")
    private Boolean isPublic;

    @NotNull(message = "displayOrder is required")
    @Min(value = 1, message = "displayOrder must be between 1 and 5")
    @Max(value = 5, message = "displayOrder must be between 1 and 5")
    private Integer displayOrder;

    private String explanation;
}
