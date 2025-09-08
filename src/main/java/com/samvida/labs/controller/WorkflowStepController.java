// src/main/java/com/samvida/labs/controller/WorkflowStepController.java
package com.samvida.labs.controller;

import com.samvida.labs.entity.WorkflowStep;
import com.samvida.labs.repository.WorkflowStepRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/workflow-steps")
public class WorkflowStepController {

    private final WorkflowStepRepository workflowStepRepository;

    @Autowired
    public WorkflowStepController(WorkflowStepRepository workflowStepRepository) {
        this.workflowStepRepository = workflowStepRepository;
    }

    // POST /api/workflow-steps
    // Creates a new workflow step.
    @PostMapping
    public WorkflowStep createWorkflowStep(@RequestBody WorkflowStep step) {
        return workflowStepRepository.save(step);
    }

    // GET /api/workflow-steps
    // Retrieves a list of all workflow steps.
    @GetMapping
    public List<WorkflowStep> getAllWorkflowSteps() {
        return workflowStepRepository.findAll();
    }

    // GET /api/workflow-steps/{id}
    // Retrieves a single workflow step by its ID.
    @GetMapping("/{id}")
    public ResponseEntity<WorkflowStep> getWorkflowStepById(@PathVariable Long id) {
        Optional<WorkflowStep> step = workflowStepRepository.findById(id);
        return step.map(ResponseEntity::ok)
                   .orElseGet(() -> ResponseEntity.notFound().build());
    }

    // PUT /api/workflow-steps/{id}
    // Updates an existing workflow step.
    @PutMapping("/{id}")
    public ResponseEntity<WorkflowStep> updateWorkflowStep(@PathVariable Long id, @RequestBody WorkflowStep stepDetails) {
        Optional<WorkflowStep> step = workflowStepRepository.findById(id);
        if (step.isPresent()) {
            WorkflowStep existingStep = step.get();
            existingStep.setWorkflow(stepDetails.getWorkflow());
            existingStep.setSequence(stepDetails.getSequence());
            existingStep.setActionType(stepDetails.getActionType());
            existingStep.setParameters(stepDetails.getParameters());
            existingStep.setSettings(stepDetails.getSettings());
            existingStep.setProperties(stepDetails.getProperties());

            WorkflowStep updatedStep = workflowStepRepository.save(existingStep);
            return ResponseEntity.ok(updatedStep);
        } else {
            return ResponseEntity.notFound().build();
        }
    }

    // DELETE /api/workflow-steps/{id}
    // Deletes a workflow step by its ID.
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteWorkflowStep(@PathVariable Long id) {
        workflowStepRepository.deleteById(id);
        return ResponseEntity.noContent().build();
    }
}
