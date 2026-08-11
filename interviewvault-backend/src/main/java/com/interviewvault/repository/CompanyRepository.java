package com.interviewvault.repository;

import com.interviewvault.entity.Company;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface CompanyRepository extends JpaRepository<Company, Long> {

    List<Company> findByNameContainingIgnoreCase(String keyword);

    List<Company> findByNameStartingWithIgnoreCase(String prefix);

    boolean existsByNameIgnoreCase(String name);
}
