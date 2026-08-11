package com.interviewvault.dto.request;

import com.interviewvault.entity.Difficulty;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * Used both for a student's initial submission and for an admin's direct edit.
 * companyId is the company this question is being linked to at creation time;
 * additional companies can be linked later via AdminController#linkCompany.
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class QuestionRequest {

    @NotBlank(message = "Title is required")
    private String title;

    /** Required when submitting a NEW question (see QuestionService#submitQuestion);
     *  ignored on direct admin edits since update() never touches company links. */
    private Long companyId;

    @NotNull(message = "Topic is required")
    private Long topicId;

    @NotNull(message = "Difficulty is required")
    private Difficulty difficulty;

    @NotBlank(message = "Description is required")
    private String description;

    private String inputFormat;

    private String outputFormat;

    private String constraints;

    @NotBlank(message = "Solution/explanation is required")
    private String solutionText;

    private String externalLink;
}
