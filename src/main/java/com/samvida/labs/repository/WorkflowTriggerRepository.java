package com.samvida.labs.repository;

import com.samvida.labs.entity.WorkflowTrigger;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface WorkflowTriggerRepository extends JpaRepository<WorkflowTrigger, Long> {}