// src/main/java/com/samvida/labs/controller/WorkflowController.java
package com.samvida.labs.controller;

import com.samvida.labs.entity.Workflow;
import com.samvida.labs.service.WorkflowEngineService;
import com.samvida.labs.repository.WorkflowRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/workflows")
public class WorkflowController {

    private final WorkflowEngineService workflowEngineService;
    private final WorkflowRepository workflowRepository;

    @Autowired
    public WorkflowController(WorkflowEngineService workflowEngineService, WorkflowRepository workflowRepository) {
        this.workflowEngineService = workflowEngineService;
        this.workflowRepository = workflowRepository;
    }

    // POST /api/workflows
    // Creates a new workflow.
    @PostMapping
    public Workflow createWorkflow(@RequestBody Workflow workflow) {
        return workflowRepository.save(workflow);
    }

    // GET /api/workflows
    // Retrieves a list of all workflows.
    @GetMapping
    public List<Workflow> getAllWorkflows() {
        return workflowRepository.findAll();
    }

    // GET /api/workflows/{id}
    // Retrieves a single workflow by its ID.
    @GetMapping("/{id}")
    public ResponseEntity<Workflow> getWorkflowById(@PathVariable Long id) {
        Optional<Workflow> workflow = workflowRepository.findById(id);
        return workflow.map(ResponseEntity::ok)
                       .orElseGet(() -> ResponseEntity.notFound().build());
    }

    // PUT /api/workflows/{id}
    // Updates an existing workflow.
    @PutMapping("/{id}")
    public ResponseEntity<Workflow> updateWorkflow(@PathVariable Long id, @RequestBody Workflow workflowDetails) {
        Optional<Workflow> workflow = workflowRepository.findById(id);
        if (workflow.isPresent()) {
            Workflow existingWorkflow = workflow.get();
            existingWorkflow.setName(workflowDetails.getName());
            existingWorkflow.setDescription(workflowDetails.getDescription());
            existingWorkflow.setActive(workflowDetails.getActive());
            existingWorkflow.setSettings(workflowDetails.getSettings());
            existingWorkflow.setProperties(workflowDetails.getProperties());
            
            // Note: Steps and triggers would be updated via their own controllers or dedicated service methods.

            Workflow updatedWorkflow = workflowRepository.save(existingWorkflow);
            return ResponseEntity.ok(updatedWorkflow);
        } else {
            return ResponseEntity.notFound().build();
        }
    }

    // DELETE /api/workflows/{id}
    // Deletes a workflow by its ID.
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteWorkflow(@PathVariable Long id) {
        workflowRepository.deleteById(id);
        return ResponseEntity.noContent().build();
    }
    
    // POST /api/workflows/{id}/trigger
    // This endpoint handles manual triggers for a specific workflow.
    @PostMapping("/{id}/trigger")
    public ResponseEntity<String> triggerManualWorkflow(@PathVariable Long id) {
        Optional<Workflow> workflow = workflowRepository.findById(id);

        if (workflow.isPresent()) {
            if (workflow.get().getActive()) {
                // Execute the workflow asynchronously to avoid blocking the request.
                new Thread(() -> workflowEngineService.executeWorkflow(workflow.get())).start();
                return ResponseEntity.ok("Manual workflow triggered successfully.");
            } else {
                return ResponseEntity.badRequest().body("Workflow is not active.");
            }
        } else {
            return ResponseEntity.notFound().build();
        }
    }
}
