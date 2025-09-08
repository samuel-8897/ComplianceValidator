package com.samvida.labs.repository;

import com.samvida.labs.entity.CustomRule;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface CustomRuleRepository extends JpaRepository<CustomRule, Long> {}
