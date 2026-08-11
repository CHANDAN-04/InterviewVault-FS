package com.interviewvault.repository;

import com.interviewvault.entity.CompanyQuestion;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface CompanyQuestionRepository extends JpaRepository<CompanyQuestion, Long> {

    List<CompanyQuestion> findByCompany_CompanyId(Long companyId);

    List<CompanyQuestion> findByQuestion_QuestionId(Long questionId);

    boolean existsByCompany_CompanyIdAndQuestion_QuestionId(Long companyId, Long questionId);
}
