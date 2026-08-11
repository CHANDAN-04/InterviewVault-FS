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
public class ProgressSummaryResponse {
    private long totalAttempted;
    private long totalSolved;
    private long totalBookmarked;
    // Solved breakdown by difficulty
    private long easySolved;
    private long mediumSolved;
    private long hardSolved;
}
