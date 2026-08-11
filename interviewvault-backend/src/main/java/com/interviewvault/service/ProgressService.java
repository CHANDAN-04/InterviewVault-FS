package com.interviewvault.service;

import com.interviewvault.dto.request.ProgressRequest;
import com.interviewvault.dto.response.ProgressResponse;
import com.interviewvault.dto.response.ProgressSummaryResponse;

import java.util.List;

public interface ProgressService {

    ProgressResponse markStatus(Long userId, ProgressRequest request);

    List<ProgressResponse> getProgressByUser(Long userId);

    ProgressSummaryResponse getSummary(Long userId);

    void removeProgress(Long userId, Long questionId);
}
