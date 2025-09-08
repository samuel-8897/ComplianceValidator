package com.samvida.labs.controller;

import com.samvida.labs.entity.AuditLog;
import com.samvida.labs.service.AuditService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/audit-logs")
public class AuditController {

    private final AuditService auditService;

    @Autowired
    public AuditController(AuditService auditService) {
        this.auditService = auditService;
    }

    // GET /api/audit-logs
    // Retrieves a list of all audit entries.
    @GetMapping
    public List<AuditLog> getAllAuditLogs() {
        return auditService.findAll();
    }

    // GET /api/audit-logs/{id}
    // Retrieves a single audit entry by its ID.
    @GetMapping("/{id}")
    public ResponseEntity<AuditLog> getAuditLogById(@PathVariable Long id) {
        Optional<AuditLog> auditLog = auditService.findById(id);
        return auditLog.map(ResponseEntity::ok).orElseGet(() -> ResponseEntity.notFound().build());
    }

    // GET /api/audit-logs/by-user/{userId}
    // Retrieves a list of audit entries for a specific user.
    @GetMapping("/by-user/{userId}")
    public List<AuditLog> getAuditLogsByUserId(@PathVariable Long userId) {
        return auditService.findByUserId(userId);
    }
}
