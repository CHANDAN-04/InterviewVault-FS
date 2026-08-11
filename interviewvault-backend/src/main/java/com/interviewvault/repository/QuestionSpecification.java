package com.interviewvault.repository;

import com.interviewvault.entity.Company;
import com.interviewvault.entity.Difficulty;
import com.interviewvault.entity.Question;
import com.interviewvault.entity.QuestionStatus;
import org.springframework.data.jpa.domain.Specification;

/**
 * Builds dynamic WHERE predicates for the Question search/filter endpoint so the
 * service layer can combine company + topic + difficulty + keyword + status in any
 * combination without a combinatorial explosion of repository query methods.
 */
public final class QuestionSpecification {

    private QuestionSpecification() {
    }

    public static Specification<Question> hasStatus(QuestionStatus status) {
        return (root, query, cb) -> status == null ? null : cb.equal(root.get("status"), status);
    }

    public static Specification<Question> hasTopic(Long topicId) {
        return (root, query, cb) -> topicId == null ? null : cb.equal(root.get("topic").get("topicId"), topicId);
    }

    public static Specification<Question> hasDifficulty(Difficulty difficulty) {
        return (root, query, cb) -> difficulty == null ? null : cb.equal(root.get("difficulty"), difficulty);
    }

    public static Specification<Question> hasCompany(Long companyId) {
        return (root, query, cb) -> {
            if (companyId == null) {
                return null;
            }
            query.distinct(true);
            var join = root.join("companyLinks", jakarta.persistence.criteria.JoinType.INNER);
            return cb.equal(join.<Company>get("company").get("companyId"), companyId);
        };
    }

    public static Specification<Question> titleContains(String keyword) {
        return (root, query, cb) -> {
            if (keyword == null || keyword.isBlank()) {
                return null;
            }
            return cb.like(cb.lower(root.get("title")), "%" + keyword.toLowerCase() + "%");
        };
    }

    /** Matches questions whose title starts with the given prefix. */
    public static Specification<Question> titleStartsWith(String prefix) {
        return (root, query, cb) -> {
            if (prefix == null || prefix.isBlank()) {
                return null;
            }
            return cb.like(cb.lower(root.get("title")), prefix.toLowerCase() + "%");
        };
    }

    /** Matches questions whose title OR any linked company name contains the keyword. */
    public static Specification<Question> titleOrCompanyContains(String keyword) {
        return (root, query, cb) -> {
            if (keyword == null || keyword.isBlank()) {
                return null;
            }
            query.distinct(true);
            String pattern = "%" + keyword.toLowerCase() + "%";
            var companyJoin = root.join("companyLinks", jakarta.persistence.criteria.JoinType.LEFT);
            var titlePredicate = cb.like(cb.lower(root.get("title")), pattern);
            var companyPredicate = cb.like(cb.lower(companyJoin.get("company").get("name")), pattern);
            return cb.or(titlePredicate, companyPredicate);
        };
    }

    /** Matches questions whose title OR any linked company name starts with the given prefix. */
    public static Specification<Question> titleOrCompanyStartsWith(String prefix) {
        return (root, query, cb) -> {
            if (prefix == null || prefix.isBlank()) {
                return null;
            }
            query.distinct(true);
            String pattern = prefix.toLowerCase() + "%";
            var companyJoin = root.join("companyLinks", jakarta.persistence.criteria.JoinType.LEFT);
            var titlePredicate = cb.like(cb.lower(root.get("title")), pattern);
            var companyPredicate = cb.like(cb.lower(companyJoin.get("company").get("name")), pattern);
            return cb.or(titlePredicate, companyPredicate);
        };
    }
}
