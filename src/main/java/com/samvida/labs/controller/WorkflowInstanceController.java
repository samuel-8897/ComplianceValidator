// src/main/java/com/samvida/labs/controller/WorkflowInstanceController.java
package com.samvida.labs.controller;

import com.samvida.labs.entity.WorkflowInstance;
import com.samvida.labs.repository.WorkflowInstanceRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/workflow-instances")
public class WorkflowInstanceController {

    private final WorkflowInstanceRepository workflowInstanceRepository;

    @Autowired
    public WorkflowInstanceController(WorkflowInstanceRepository workflowInstanceRepository) {
        this.workflowInstanceRepository = workflowInstanceRepository;
    }

    // GET /api/workflow-instances
    // Retrieves a list of all workflow instances.
    @GetMapping
    public List<WorkflowInstance> getAllWorkflowInstances() {
        return workflowInstanceRepository.findAll();
    }

    // GET /api/workflow-instances/{id}
    // Retrieves a single workflow instance by its ID.
    @GetMapping("/{id}")
    public ResponseEntity<WorkflowInstance> getWorkflowInstanceById(@PathVariable Long id) {
        Optional<WorkflowInstance> instance = workflowInstanceRepository.findById(id);
        return instance.map(ResponseEntity::ok)
                       .orElseGet(() -> ResponseEntity.notFound().build());
    }
}
