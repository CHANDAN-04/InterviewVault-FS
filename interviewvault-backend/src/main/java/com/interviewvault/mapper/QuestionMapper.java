package com.interviewvault.mapper;

import com.interviewvault.dto.response.QuestionResponse;
import com.interviewvault.dto.response.QuestionSummaryResponse;
import com.interviewvault.entity.CompanyQuestion;
import com.interviewvault.entity.Question;
import com.interviewvault.entity.User;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
public class QuestionMapper {

    public QuestionSummaryResponse toSummary(Question q) {
        List<String> companyNames = q.getCompanyLinks() == null ? List.of() :
                q.getCompanyLinks().stream()
                        .map(CompanyQuestion::getCompany)
                        .map(c -> c.getName())
                        .toList();
        return QuestionSummaryResponse.builder()
                .questionId(q.getQuestionId())
                .title(q.getTitle())
                .topicName(q.getTopic() != null ? q.getTopic().getName() : null)
                .difficulty(q.getDifficulty())
                .status(q.getStatus())
                .externalLink(q.getExternalLink())
                .companyNames(companyNames)
                .build();
    }

    public QuestionResponse toResponse(Question q) {
        List<String> companyNames = q.getCompanyLinks() == null ? List.of() :
                q.getCompanyLinks().stream()
                        .map(CompanyQuestion::getCompany)
                        .map(c -> c.getName())
                        .toList();

        User submitter = q.getSubmittedBy();
        User approver = q.getApprovedBy();

        return QuestionResponse.builder()
                .questionId(q.getQuestionId())
                .title(q.getTitle())
                .topicId(q.getTopic() != null ? q.getTopic().getTopicId() : null)
                .topicName(q.getTopic() != null ? q.getTopic().getName() : null)
                .difficulty(q.getDifficulty())
                .description(q.getDescription())
                .inputFormat(q.getInputFormat())
                .outputFormat(q.getOutputFormat())
                .constraints(q.getConstraints())
                .solutionText(q.getSolutionText())
                .externalLink(q.getExternalLink())
                .status(q.getStatus())
                .companies(companyNames)
                .submittedByName(submitter != null ? submitter.getName() : null)
                .approvedByName(approver != null ? approver.getName() : null)
                .createdAt(q.getCreatedAt())
                .updatedAt(q.getUpdatedAt())
                .build();
    }
}
