package com.interviewvault.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class GlobalSearchResponse {
    private List<CompanyResponse> companies;
    private List<TopicResponse> topics;
    private List<QuestionSummaryResponse> questions;
}
