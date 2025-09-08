package com.samvida.labs.repository;

import com.samvida.labs.entity.AnonymizationTask;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface AnonymizationTaskRepository extends JpaRepository<AnonymizationTask, Long> {}