package com.samvida.labs.repository;

import com.samvida.labs.entity.RiskPrediction;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface RiskPredictionRepository extends JpaRepository<RiskPrediction, Long> {}
