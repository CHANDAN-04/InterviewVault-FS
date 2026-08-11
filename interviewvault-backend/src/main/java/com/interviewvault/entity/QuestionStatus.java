package com.interviewvault.entity;

/**
 * Moderation state of a Question.
 * PENDING   -> submitted by a student, awaiting admin review
 * APPROVED  -> visible to all students
 * REJECTED  -> hidden; kept for audit/history
 */
public enum QuestionStatus {
    PENDING,
    APPROVED,
    REJECTED
}
