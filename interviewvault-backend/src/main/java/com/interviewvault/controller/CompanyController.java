package com.interviewvault.controller;

import com.interviewvault.dto.response.CompanyResponse;
import com.interviewvault.service.CompanyService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Public read endpoints for browsing companies. Create/update/delete live under
 * AdminController since they are ADMIN-only actions.
 */
@RestController
@RequestMapping("/api/companies")
@RequiredArgsConstructor
public class CompanyController {

    private final CompanyService companyService;

    @GetMapping
    public List<CompanyResponse> getAllCompanies(
            @RequestParam(required = false) String keyword) {
        if (keyword != null && !keyword.isBlank()) {
            return companyService.searchByName(keyword, true);
        }
        return companyService.getAllCompanies();
    }

    @GetMapping("/search")
    public List<CompanyResponse> searchCompanies(
            @RequestParam String keyword,
            @RequestParam(defaultValue = "true") boolean startsWith) {
        return companyService.searchByName(keyword, startsWith);
    }

    @GetMapping("/{companyId}")
    public CompanyResponse getCompany(@PathVariable Long companyId) {
        return companyService.getById(companyId);
    }
}
