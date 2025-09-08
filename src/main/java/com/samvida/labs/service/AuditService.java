package com.samvida.labs.service;

import com.samvida.labs.entity.AuditLog;
import com.samvida.labs.repository.AuditLogRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class AuditService {

    private final AuditLogRepository auditLogRepository;

    @Autowired
    public AuditService(AuditLogRepository auditLogRepository) {
        this.auditLogRepository = auditLogRepository;
    }

    // Exposes API to retrieve all audit entries.
    public List<AuditLog> findAll() {
        return auditLogRepository.findAll();
    }

    // Exposes API to retrieve a single audit entry by its ID.
    public Optional<AuditLog> findById(Long id) {
        return auditLogRepository.findById(id);
    }

    // Exposes an API to search/filter audit entries by user ID.
    public List<AuditLog> findByUserId(Long userId) {
        return auditLogRepository.findByUserId(userId);
    }
}