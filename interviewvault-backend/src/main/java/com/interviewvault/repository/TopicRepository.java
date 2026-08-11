package com.interviewvault.repository;

import com.interviewvault.entity.Topic;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface TopicRepository extends JpaRepository<Topic, Long> {

    boolean existsByNameIgnoreCase(String name);

    List<Topic> findByNameStartingWithIgnoreCase(String prefix);

    List<Topic> findByNameContainingIgnoreCase(String keyword);
}
