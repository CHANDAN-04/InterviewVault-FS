package com.interviewvault.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/** Returned for public test cases only — never for hidden ones. */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class TestCaseResponse {

    private Long testCaseId;
    private Integer displayOrder;
    private String input;
    private String expectedOutput;
    private String explanation;
}
