package com.samvida.labs.repository;

import com.samvida.labs.entity.RetentionPolicy;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface RetentionPolicyRepository extends JpaRepository<RetentionPolicy, Long> {}