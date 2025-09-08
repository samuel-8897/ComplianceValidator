package com.samvida.labs.repository;

import com.samvida.labs.entity.ComplianceRule;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ComplianceRuleRepository extends JpaRepository<ComplianceRule, Long> {}
