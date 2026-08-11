package com.interviewvault.service.impl;

import com.interviewvault.dto.request.CompanyRequest;
import com.interviewvault.dto.response.CompanyResponse;
import com.interviewvault.entity.Company;
import com.interviewvault.exception.DuplicateResourceException;
import com.interviewvault.exception.ResourceNotFoundException;
import com.interviewvault.mapper.CompanyMapper;
import com.interviewvault.repository.CompanyRepository;
import com.interviewvault.service.CompanyService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class CompanyServiceImpl implements CompanyService {

    private final CompanyRepository companyRepository;
    private final CompanyMapper companyMapper;

    @Override
    public List<CompanyResponse> getAllCompanies() {
        return companyRepository.findAll().stream()
                .map(companyMapper::toResponse)
                .toList();
    }

    @Override
    public List<CompanyResponse> searchByName(String keyword, boolean startsWith) {
        List<Company> results = startsWith
                ? companyRepository.findByNameStartingWithIgnoreCase(keyword)
                : companyRepository.findByNameContainingIgnoreCase(keyword);
        return results.stream().map(companyMapper::toResponse).toList();
    }

    @Override
    public CompanyResponse getById(Long companyId) {
        Company company = findOrThrow(companyId);
        return companyMapper.toResponse(company);
    }

    @Override
    @Transactional
    public CompanyResponse create(CompanyRequest request) {
        if (companyRepository.existsByNameIgnoreCase(request.getName())) {
            throw new DuplicateResourceException("A company named '" + request.getName() + "' already exists");
        }
        Company company = Company.builder()
                .name(request.getName())
                .logoUrl(request.getLogoUrl())
                .description(request.getDescription())
                .build();
        return companyMapper.toResponse(companyRepository.save(company));
    }

    @Override
    @Transactional
    public CompanyResponse update(Long companyId, CompanyRequest request) {
        Company company = findOrThrow(companyId);
        company.setName(request.getName());
        company.setLogoUrl(request.getLogoUrl());
        company.setDescription(request.getDescription());
        return companyMapper.toResponse(companyRepository.save(company));
    }

    @Override
    @Transactional
    public void delete(Long companyId) {
        Company company = findOrThrow(companyId);
        companyRepository.delete(company);
    }

    private Company findOrThrow(Long companyId) {
        return companyRepository.findById(companyId)
                .orElseThrow(() -> new ResourceNotFoundException("Company not found with id: " + companyId));
    }
}
