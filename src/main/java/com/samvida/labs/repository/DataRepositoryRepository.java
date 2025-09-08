package com.samvida.labs.repository;

import com.samvida.labs.entity.DataRepository;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DataRepositoryRepository extends JpaRepository<DataRepository, Long> {}
