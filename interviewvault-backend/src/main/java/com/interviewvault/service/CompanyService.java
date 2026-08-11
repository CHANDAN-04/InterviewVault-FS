package com.interviewvault.service;

import com.interviewvault.dto.request.CompanyRequest;
import com.interviewvault.dto.response.CompanyResponse;

import java.util.List;

public interface CompanyService {

    List<CompanyResponse> getAllCompanies();

    List<CompanyResponse> searchByName(String keyword, boolean startsWith);

    CompanyResponse getById(Long companyId);

    CompanyResponse create(CompanyRequest request);

    CompanyResponse update(Long companyId, CompanyRequest request);

    void delete(Long companyId);
}
