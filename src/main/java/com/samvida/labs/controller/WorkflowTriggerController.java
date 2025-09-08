// src/main/java/com/samvida/labs/controller/WorkflowTriggerController.java
package com.samvida.labs.controller;

import com.samvida.labs.entity.WorkflowTrigger;
import com.samvida.labs.repository.WorkflowTriggerRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/workflow-triggers")
public class WorkflowTriggerController {

    private final WorkflowTriggerRepository workflowTriggerRepository;

    @Autowired
    public WorkflowTriggerController(WorkflowTriggerRepository workflowTriggerRepository) {
        this.workflowTriggerRepository = workflowTriggerRepository;
    }

    // POST /api/workflow-triggers
    // Creates a new workflow trigger.
    @PostMapping
    public WorkflowTrigger createWorkflowTrigger(@RequestBody WorkflowTrigger trigger) {
        return workflowTriggerRepository.save(trigger);
    }

    // GET /api/workflow-triggers
    // Retrieves a list of all workflow triggers.
    @GetMapping
    public List<WorkflowTrigger> getAllWorkflowTriggers() {
        return workflowTriggerRepository.findAll();
    }

    // GET /api/workflow-triggers/{id}
    // Retrieves a single workflow trigger by its ID.
    @GetMapping("/{id}")
    public ResponseEntity<WorkflowTrigger> getWorkflowTriggerById(@PathVariable Long id) {
        Optional<WorkflowTrigger> trigger = workflowTriggerRepository.findById(id);
        return trigger.map(ResponseEntity::ok)
                      .orElseGet(() -> ResponseEntity.notFound().build());
    }

    // PUT /api/workflow-triggers/{id}
    // Updates an existing workflow trigger.
    @PutMapping("/{id}")
    public ResponseEntity<WorkflowTrigger> updateWorkflowTrigger(@PathVariable Long id, @RequestBody WorkflowTrigger triggerDetails) {
        Optional<WorkflowTrigger> trigger = workflowTriggerRepository.findById(id);
        if (trigger.isPresent()) {
            WorkflowTrigger existingTrigger = trigger.get();
            existingTrigger.setWorkflow(triggerDetails.getWorkflow());
            existingTrigger.setTriggerType(triggerDetails.getTriggerType());
            existingTrigger.setTriggerParams(triggerDetails.getTriggerParams());
            existingTrigger.setActive(triggerDetails.getActive());
            existingTrigger.setProperties(triggerDetails.getProperties());

            WorkflowTrigger updatedTrigger = workflowTriggerRepository.save(existingTrigger);
            return ResponseEntity.ok(updatedTrigger);
        } else {
            return ResponseEntity.notFound().build();
        }
    }

    // DELETE /api/workflow-triggers/{id}
    // Deletes a workflow trigger by its ID.
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteWorkflowTrigger(@PathVariable Long id) {
        workflowTriggerRepository.deleteById(id);
        return ResponseEntity.noContent().build();
    }
}
