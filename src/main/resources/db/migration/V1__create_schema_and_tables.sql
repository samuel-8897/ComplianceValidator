CREATE TABLE core_users (
  user_id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  email            VARCHAR(255) NOT NULL UNIQUE,
  password_hash    VARCHAR(255) NOT NULL,
  full_name        VARCHAR(255),
  is_active        TINYINT(1)   NOT NULL DEFAULT 1,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP,
  INDEX(email)
);

CREATE TABLE core_roles (
  role_id          SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name             VARCHAR(100) NOT NULL,
  description      TEXT,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP
);
CREATE TABLE core_user_roles (
  user_id          BIGINT UNSIGNED NOT NULL,
  role_id          SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY(user_id, role_id),
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY(user_id) REFERENCES core_users(user_id),
  FOREIGN KEY(role_id) REFERENCES core_roles(role_id)
);
CREATE TABLE core_permissions (
  permission_id    SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name             VARCHAR(100) NOT NULL UNIQUE,
  description      TEXT,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP
);
CREATE TABLE core_role_permissions (
  role_id          SMALLINT UNSIGNED NOT NULL,
  permission_id    SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY(role_id, permission_id),
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY(role_id) REFERENCES core_roles(role_id),
  FOREIGN KEY(permission_id) REFERENCES core_permissions(permission_id)
);
CREATE TABLE core_regions (
  region_code      VARCHAR(10) PRIMARY KEY,
  name             VARCHAR(100) NOT NULL,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP
);
CREATE TABLE core_compliance_rules (
  rule_id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  code             VARCHAR(50) NOT NULL UNIQUE,
  regulation       VARCHAR(50) NOT NULL,
  severity_level   ENUM('LOW','MEDIUM','HIGH','CRITICAL') NOT NULL,
  description      TEXT,
  region_code      VARCHAR(10) NULL,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY(region_code) REFERENCES core_regions(region_code)
);
CREATE TABLE core_custom_rules (
  custom_rule_id   BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  base_rule_id     BIGINT UNSIGNED NULL,
  name             VARCHAR(100) NOT NULL,
  expression       TEXT        NOT NULL,
  active           TINYINT(1)  NOT NULL DEFAULT 1,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY(base_rule_id) REFERENCES core_compliance_rules(rule_id)
);

-- 3. DATA SCANNING & PRIVACY OPERATIONS

CREATE TABLE core_data_repositories (
  repo_id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name             VARCHAR(150) NOT NULL,
  type             ENUM('S3','Database','FileShare','API') NOT NULL,
  connection_info  JSON       NOT NULL,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP
);
CREATE TABLE core_scan_jobs (
  job_id           BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  repo_id          BIGINT UNSIGNED NOT NULL,
  started_at       DATETIME   NOT NULL,
  finished_at      DATETIME   NULL,
  status           ENUM('PENDING','RUNNING','COMPLETED','FAILED') NOT NULL,
  summary          JSON,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY(repo_id) REFERENCES core_data_repositories(repo_id)
);
CREATE TABLE core_scan_results (
  result_id        BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  job_id           BIGINT UNSIGNED NOT NULL,
  rule_id          BIGINT UNSIGNED NOT NULL,
  object_path      VARCHAR(500),
  details          JSON,
  detected_at      DATETIME   NOT NULL DEFAULT CURRENT_TIMESTAMP,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY(job_id) REFERENCES core_scan_jobs(job_id),
  FOREIGN KEY(rule_id) REFERENCES core_compliance_rules(rule_id)
);
CREATE TABLE core_anonymization_tasks (
  task_id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  result_id        BIGINT UNSIGNED NOT NULL,
  method           VARCHAR(50) NOT NULL,
  parameters       JSON,
  executed_at      DATETIME,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY(result_id) REFERENCES core_scan_results(result_id)
);
CREATE TABLE core_encryption_keys (
  key_id           BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  key_identifier   VARCHAR(100) NOT NULL,
  algorithm        VARCHAR(50) NOT NULL,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP
);

-- 4. AUDIT LOGS (MANDATORY)
CREATE TABLE core_audit_logs (
  audit_id         BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id          BIGINT UNSIGNED NULL,
  action           VARCHAR(100) NOT NULL,
  target_table     VARCHAR(100) NULL,
  target_id        VARCHAR(100) NULL,
  before_state     JSON,
  after_state      JSON,
  occurred_at      DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP
);

 -- 5. REPORTS & DASHBOARDS
 CREATE TABLE core_reports (
  report_id        BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name             VARCHAR(150) NOT NULL,
  created_by       BIGINT UNSIGNED NOT NULL,
  parameters       JSON,
  report_data      LONGBLOB,
  properties       JSON,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY(created_by) REFERENCES core_users(user_id)
);

-- 6. ADVANCED FEATURES MODULES
-- AI‑DRIVEN RISK PREDICTIONS

CREATE TABLE core_risk_predictions (
  prediction_id    BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  job_id           BIGINT UNSIGNED NULL,
  predicted_at     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  risk_score       DECIMAL(5,2),
  factors          JSON,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  FOREIGN KEY(job_id) REFERENCES core_scan_jobs(job_id)
);

-- WORKFLOW AUTOMATION & CONFIGURATION
CREATE TABLE core_workflows (
  workflow_id      BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name             VARCHAR(150) NOT NULL,
  description      TEXT,
  active           TINYINT(1)   NOT NULL DEFAULT 1,
  settings         JSON         NULL,    -- DB‑level configuration for schedules, retries, thresholds
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP
);
CREATE TABLE core_workflow_triggers (
  trigger_id       BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  workflow_id      BIGINT UNSIGNED NOT NULL,
  trigger_type     ENUM('SCHEDULE','EVENT','MANUAL') NOT NULL,
  trigger_params   JSON         NOT NULL,  -- cron expression, event name, or manual flags
  active           TINYINT(1)   NOT NULL DEFAULT 1,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY(workflow_id) REFERENCES core_workflows(workflow_id)
);
CREATE TABLE core_workflow_steps (
  step_id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  workflow_id      BIGINT UNSIGNED NOT NULL,
  sequence         INT UNSIGNED NOT NULL,
  action_type      VARCHAR(100) NOT NULL,
  parameters       JSON,
  settings         JSON         NULL,    -- step‑level config (timeouts, retries)
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY(workflow_id) REFERENCES core_workflows(workflow_id)
);
CREATE TABLE core_workflow_instances (
  instance_id      BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  workflow_id      BIGINT UNSIGNED NOT NULL,
  status           ENUM('PENDING','RUNNING','COMPLETED','FAILED') NOT NULL,
  started_at       DATETIME     NOT NULL,
  completed_at     DATETIME     NULL,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_by       BIGINT UNSIGNED,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY(workflow_id) REFERENCES core_workflows(workflow_id)
);

-- CONSENT & RETENTION
CREATE TABLE core_consent_records (
  consent_id       BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  subject_id       VARCHAR(100) NOT NULL,
  data_type        VARCHAR(50)  NOT NULL,
  granted_at       DATETIME     NOT NULL,
  revoked_at       DATETIME NULL,
  properties       JSON
);
CREATE TABLE core_retention_policies (
  policy_id        BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name             VARCHAR(100) NOT NULL,
  description      TEXT,
  retention_days   INT UNSIGNED NOT NULL,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP
);
-- INTEGRATIONS
CREATE TABLE core_integrations (
  integration_id   BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name             VARCHAR(100) NOT NULL,
  config           JSON       NOT NULL,
  enabled          TINYINT(1) NOT NULL DEFAULT 1,
  properties       JSON,
  created_by       BIGINT UNSIGNED,
  created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at       DATETIME     ON UPDATE CURRENT_TIMESTAMP
);
