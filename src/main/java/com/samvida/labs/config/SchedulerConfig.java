// src/main/java/com/samvida/labs/config/SchedulerConfig.java
package com.samvida.labs.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.scheduling.TaskScheduler;
import org.springframework.scheduling.concurrent.ThreadPoolTaskScheduler;

// The @Configuration annotation tells Spring that this class contains bean definitions.
@Configuration
public class SchedulerConfig {

    // The @Bean annotation creates a bean of type TaskScheduler.
    // ThreadPoolTaskScheduler is a common implementation that uses a thread pool
    // to execute scheduled tasks.
    @Bean
    public TaskScheduler taskScheduler() {
        ThreadPoolTaskScheduler scheduler = new ThreadPoolTaskScheduler();
        // You can configure the size of the thread pool here.
        // A larger pool allows more tasks to run concurrently.
        scheduler.setPoolSize(10);
        scheduler.setThreadNamePrefix("workflow-scheduler-");
        scheduler.initialize();
        return scheduler;
    }
}
