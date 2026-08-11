package com.interviewvault.mapper;

import com.interviewvault.dto.response.CompanyResponse;
import com.interviewvault.entity.Company;
import org.springframework.stereotype.Component;

@Component
public class CompanyMapper {

    public CompanyResponse toResponse(Company company) {
        if (company == null) {
            return null;
        }
        return CompanyResponse.builder()
                .companyId(company.getCompanyId())
                .name(company.getName())
                .logoUrl(company.getLogoUrl())
                .description(company.getDescription())
                .build();
    }
}
