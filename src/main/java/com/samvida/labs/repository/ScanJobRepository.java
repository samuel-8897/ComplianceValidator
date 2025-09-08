package com.samvida.labs.repository;

import com.samvida.labs.entity.ScanJob;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ScanJobRepository extends JpaRepository<ScanJob, Long> {}
