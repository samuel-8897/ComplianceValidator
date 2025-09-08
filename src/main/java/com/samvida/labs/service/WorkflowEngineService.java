package com.samvida.labs.service;

import com.samvida.labs.entity.Workflow;
import com.samvida.labs.entity.WorkflowInstance;
import com.samvida.labs.entity.WorkflowStep;
import com.samvida.labs.entity.WorkflowTrigger;
//import com.samvida.labs.config.SchedulerConfig;
import com.samvida.labs.repository.WorkflowInstanceRepository;
import com.samvida.labs.repository.WorkflowRepository;
import com.samvida.labs.repository.WorkflowTriggerRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.context.event.EventListener;
import org.springframework.scheduling.TaskScheduler;
import org.springframework.scheduling.support.CronTrigger;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.ConcurrentHashMap;

@Service
public class WorkflowEngineService {

    private static final Logger logger = LoggerFactory.getLogger(WorkflowEngineService.class);

    private final WorkflowRepository workflowRepository;
    private final WorkflowTriggerRepository workflowTriggerRepository;
    private final WorkflowInstanceRepository workflowInstanceRepository;
    private final ApplicationEventPublisher eventPublisher;
    private final TaskScheduler taskScheduler;

    private final ConcurrentHashMap<Long, ScheduledFuture<?>> scheduledTasks = new ConcurrentHashMap<>();

    @Autowired
    public WorkflowEngineService(WorkflowRepository workflowRepository,
                                 WorkflowTriggerRepository workflowTriggerRepository,
                                 WorkflowInstanceRepository workflowInstanceRepository,
                                 ApplicationEventPublisher eventPublisher,
                                 TaskScheduler taskScheduler) {
        this.workflowRepository = workflowRepository;
        this.workflowTriggerRepository = workflowTriggerRepository;
        this.workflowInstanceRepository = workflowInstanceRepository;
        this.eventPublisher = eventPublisher;
        this.taskScheduler = taskScheduler;
    }

    @EventListener(ApplicationReadyEvent.class)
    public void startScheduledWorkflows() {
        logger.info("Application ready. Starting scheduled workflows...");
        List<WorkflowTrigger> scheduledTriggers = workflowTriggerRepository.findAll();

        for (WorkflowTrigger trigger : scheduledTriggers) {
            if ("SCHEDULE".equals(trigger.getTriggerType()) && trigger.getActive()) {
                scheduleWorkflow(trigger);
            }
        }
    }

    private void scheduleWorkflow(WorkflowTrigger trigger) {
        // The cron expression is now in the 'triggerParams' map.
        String cronExpression = (String) trigger.getTriggerParams().get("cron");
        if (cronExpression != null && !cronExpression.isEmpty()) {
            ScheduledFuture<?> scheduledTask = taskScheduler.schedule(() -> {
                executeWorkflow(trigger.getWorkflow());
            }, new CronTrigger(cronExpression));
            scheduledTasks.put(trigger.getTriggerId(), scheduledTask);
            logger.info("Scheduled workflow '{}' with cron expression '{}'",
                    trigger.getWorkflow().getName(), cronExpression);
        }
    }

    /**
     * Executes a workflow. This is the main entry point for starting a workflow instance.
     * It creates a new workflow instance, sets the status to RUNNING, and then
     * proceeds to execute each step sequentially.
     *
     * @param workflow The workflow to be executed.
     */
    public void executeWorkflow(Workflow workflow) {
        logger.info("Executing workflow: {}", workflow.getName());

        // Create and save a new workflow instance to track execution.
        WorkflowInstance instance = new WorkflowInstance();
        instance.setWorkflow(workflow);
        instance.setStatus("RUNNING");
        instance.setStartedAt(LocalDateTime.now());
        workflowInstanceRepository.save(instance);

        try {
            // Get the workflow steps and sort them by their sequence.
            List<WorkflowStep> sortedSteps = workflow.getSteps()
                    .stream()
                    .sorted(Comparator.comparingInt(WorkflowStep::getSequence))
                    .toList();

            for (WorkflowStep step : sortedSteps) {
                // Execute each step. For simplicity, we just log here.
                logger.info("Executing step {} for workflow instance {}: {}",
                        step.getSequence(), instance.getInstanceId(), step.getActionType());
                
                // You would implement the actual step logic (e.g., API calls, service method invocations) here.
                Thread.sleep(1000); // Simulate work
            }

            // Mark the instance as completed after all steps are executed.
            instance.setStatus("COMPLETED");
            instance.setCompletedAt(LocalDateTime.now());
            logger.info("Workflow execution completed for instance: {}", instance.getInstanceId());
        } catch (Exception e) {
            // If any step fails, mark the instance as FAILED.
            instance.setStatus("FAILED");
            instance.setCompletedAt(LocalDateTime.now());
            instance.setProperties(Map.of("error", e.getMessage()));
            logger.error("Workflow execution failed for instance {}: {}", instance.getInstanceId(), e.getMessage());
        } finally {
            // Always save the final state of the workflow instance.
            workflowInstanceRepository.save(instance);
        }
    }
}
