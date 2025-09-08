
-- V3__audit_triggers.sql

-- Trigger: AFTER INSERT on core_users
DELIMITER $$
CREATE TRIGGER trg_core_users_audit_insert
AFTER INSERT ON core_users
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_users',
    CAST(NEW.user_id AS CHAR),
    NULL,
    JSON_OBJECT(
      'user_id', NEW.user_id,
      'email', NEW.email,
      'full_name', NEW.full_name,
      'is_active', NEW.is_active,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- Trigger: AFTER UPDATE on core_users

CREATE TRIGGER trg_core_users_audit_update
AFTER UPDATE ON core_users
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_users',
    CAST(NEW.user_id AS CHAR),
    JSON_OBJECT(
      'user_id', OLD.user_id,
      'email', OLD.email,
      'full_name', OLD.full_name,
      'is_active', OLD.is_active,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'user_id', NEW.user_id,
      'email', NEW.email,
      'full_name', NEW.full_name,
      'is_active', NEW.is_active,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- Trigger: AFTER DELETE on core_users

CREATE TRIGGER trg_core_users_audit_delete
AFTER DELETE ON core_users
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_users',
    CAST(OLD.user_id AS CHAR),
    JSON_OBJECT(
      'user_id', OLD.user_id,
      'email', OLD.email,
      'full_name', OLD.full_name,
      'is_active', OLD.is_active,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$


-- Trigger: AFTER INSERT on core_roles

CREATE TRIGGER trg_core_roles_audit_insert
AFTER INSERT ON core_roles
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_roles',
    CAST(NEW.role_id AS CHAR),
    NULL,
    JSON_OBJECT(
      'role_id', NEW.role_id,
      'name', NEW.name,
      'description', NEW.description,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- Trigger: AFTER UPDATE on core_roles

CREATE TRIGGER trg_core_roles_audit_update
AFTER UPDATE ON core_roles
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_roles',
    CAST(NEW.role_id AS CHAR),
    JSON_OBJECT(
      'role_id', OLD.role_id,
      'name', OLD.name,
      'description', OLD.description,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'role_id', NEW.role_id,
      'name', NEW.name,
      'description', NEW.description,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- Trigger: AFTER DELETE on core_roles

CREATE TRIGGER trg_core_roles_audit_delete
AFTER DELETE ON core_roles
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_roles',
    CAST(OLD.role_id AS CHAR),
    JSON_OBJECT(
      'role_id', OLD.role_id,
      'name', OLD.name,
      'description', OLD.description,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$


-- Trigger: AFTER INSERT on core_user_roles

CREATE TRIGGER trg_core_user_roles_audit_insert
AFTER INSERT ON core_user_roles
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_user_roles',
    CAST(CONCAT(NEW.user_id, '_', NEW.role_id) AS CHAR),
    NULL,
    JSON_OBJECT(
      'user_id', NEW.user_id,
      'role_id', NEW.role_id,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at
    ),
    NOW()
  );
END$$


-- Trigger: AFTER UPDATE on core_user_roles

CREATE TRIGGER trg_core_user_roles_audit_update
AFTER UPDATE ON core_user_roles
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'UPDATE',
    'core_user_roles',
    CAST(CONCAT(NEW.user_id, '_', NEW.role_id) AS CHAR),
    JSON_OBJECT(
      'user_id', OLD.user_id,
      'role_id', OLD.role_id,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at
    ),
    JSON_OBJECT(
      'user_id', NEW.user_id,
      'role_id', NEW.role_id,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at
    ),
    NOW()
  );
END$$


-- Trigger: AFTER DELETE on core_user_roles

CREATE TRIGGER trg_core_user_roles_audit_delete
AFTER DELETE ON core_user_roles
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.created_by,
    'DELETE',
    'core_user_roles',
    CAST(CONCAT(OLD.user_id, '_', OLD.role_id) AS CHAR),
    JSON_OBJECT(
      'user_id', OLD.user_id,
      'role_id', OLD.role_id,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at
    ),
    NULL,
    NOW()
  );
END$$




-- Trigger: AFTER INSERT on core_permissions

CREATE TRIGGER trg_core_permissions_audit_insert
AFTER INSERT ON core_permissions
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_permissions',
    CAST(NEW.permission_id AS CHAR),
    NULL,
    JSON_OBJECT(
      'permission_id', NEW.permission_id,
      'name', NEW.name,
      'description', NEW.description,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- Trigger: AFTER UPDATE on core_permissions

CREATE TRIGGER trg_core_permissions_audit_update
AFTER UPDATE ON core_permissions
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_permissions',
    CAST(NEW.permission_id AS CHAR),
    JSON_OBJECT(
      'permission_id', OLD.permission_id,
      'name', OLD.name,
      'description', OLD.description,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'permission_id', NEW.permission_id,
      'name', NEW.name,
      'description', NEW.description,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- Trigger: AFTER DELETE on core_permissions

CREATE TRIGGER trg_core_permissions_audit_delete
AFTER DELETE ON core_permissions
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_permissions',
    CAST(OLD.permission_id AS CHAR),
    JSON_OBJECT(
      'permission_id', OLD.permission_id,
      'name', OLD.name,
      'description', OLD.description,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$



-- Trigger: AFTER INSERT on core_role_permissions

CREATE TRIGGER trg_core_role_permissions_audit_insert
AFTER INSERT ON core_role_permissions
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_role_permissions',
    CAST(CONCAT(NEW.role_id, '_', NEW.permission_id) AS CHAR),
    NULL,
    JSON_OBJECT(
      'role_id', NEW.role_id,
      'permission_id', NEW.permission_id,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at
    ),
    NOW()
  );
END$$


-- Trigger: AFTER UPDATE on core_role_permissions

CREATE TRIGGER trg_core_role_permissions_audit_update
AFTER UPDATE ON core_role_permissions
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'UPDATE',
    'core_role_permissions',
    CAST(CONCAT(NEW.role_id, '_', NEW.permission_id) AS CHAR),
    JSON_OBJECT(
      'role_id', OLD.role_id,
      'permission_id', OLD.permission_id,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at
    ),
    JSON_OBJECT(
      'role_id', NEW.role_id,
      'permission_id', NEW.permission_id,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at
    ),
    NOW()
  );
END$$


-- Trigger: AFTER DELETE on core_role_permissions

CREATE TRIGGER trg_core_role_permissions_audit_delete
AFTER DELETE ON core_role_permissions
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.created_by,
    'DELETE',
    'core_role_permissions',
    CAST(CONCAT(OLD.role_id, '_', OLD.permission_id) AS CHAR),
    JSON_OBJECT(
      'role_id', OLD.role_id,
      'permission_id', OLD.permission_id,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at
    ),
    NULL,
    NOW()
  );
END$$


-- AFTER INSERT Trigger for core_regions

CREATE TRIGGER trg_core_regions_audit_insert
AFTER INSERT ON core_regions
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_regions',
    NEW.region_code,
    NULL,
    JSON_OBJECT(
      'region_code', NEW.region_code,
      'name', NEW.name,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$



-- AFTER UPDATE Trigger for core_regions

CREATE TRIGGER trg_core_regions_audit_update
AFTER UPDATE ON core_regions
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_regions',
    NEW.region_code,
    JSON_OBJECT(
      'region_code', OLD.region_code,
      'name', OLD.name,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'region_code', NEW.region_code,
      'name', NEW.name,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger for core_regions

CREATE TRIGGER trg_core_regions_audit_delete
AFTER DELETE ON core_regions
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_regions',
    OLD.region_code,
    JSON_OBJECT(
      'region_code', OLD.region_code,
      'name', OLD.name,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$


-- AFTER INSERT Trigger for core_compliance_rules

CREATE TRIGGER trg_core_compliance_rules_audit_insert
AFTER INSERT ON core_compliance_rules
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_compliance_rules',
    NEW.rule_id,
    NULL,
    JSON_OBJECT(
      'rule_id', NEW.rule_id,
      'code', NEW.code,
      'regulation', NEW.regulation,
      'severity_level', NEW.severity_level,
      'description', NEW.description,
      'region_code', NEW.region_code,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger for core_compliance_rules

CREATE TRIGGER trg_core_compliance_rules_audit_update
AFTER UPDATE ON core_compliance_rules
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_compliance_rules',
    NEW.rule_id,
    JSON_OBJECT(
      'rule_id', OLD.rule_id,
      'code', OLD.code,
      'regulation', OLD.regulation,
      'severity_level', OLD.severity_level,
      'description', OLD.description,
      'region_code', OLD.region_code,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'rule_id', NEW.rule_id,
      'code', NEW.code,
      'regulation', NEW.regulation,
      'severity_level', NEW.severity_level,
      'description', NEW.description,
      'region_code', NEW.region_code,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger for core_compliance_rules

CREATE TRIGGER trg_core_compliance_rules_audit_delete
AFTER DELETE ON core_compliance_rules
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_compliance_rules',
    OLD.rule_id,
    JSON_OBJECT(
      'rule_id', OLD.rule_id,
      'code', OLD.code,
      'regulation', OLD.regulation,
      'severity_level', OLD.severity_level,
      'description', OLD.description,
      'region_code', OLD.region_code,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$


-- AFTER INSERT Trigger for core_custom_rules

CREATE TRIGGER trg_core_custom_rules_audit_insert
AFTER INSERT ON core_custom_rules
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_custom_rules',
    NEW.custom_rule_id,
    NULL,
    JSON_OBJECT(
      'custom_rule_id', NEW.custom_rule_id,
      'base_rule_id', NEW.base_rule_id,
      'name', NEW.name,
      'expression', NEW.expression,
      'active', NEW.active,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger for core_custom_rules

CREATE TRIGGER trg_core_custom_rules_audit_update
AFTER UPDATE ON core_custom_rules
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_custom_rules',
    NEW.custom_rule_id,
    JSON_OBJECT(
      'custom_rule_id', OLD.custom_rule_id,
      'base_rule_id', OLD.base_rule_id,
      'name', OLD.name,
      'expression', OLD.expression,
      'active', OLD.active,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'custom_rule_id', NEW.custom_rule_id,
      'base_rule_id', NEW.base_rule_id,
      'name', NEW.name,
      'expression', NEW.expression,
      'active', NEW.active,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger for core_custom_rules

CREATE TRIGGER trg_core_custom_rules_audit_delete
AFTER DELETE ON core_custom_rules
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_custom_rules',
    OLD.custom_rule_id,
    JSON_OBJECT(
      'custom_rule_id', OLD.custom_rule_id,
      'base_rule_id', OLD.base_rule_id,
      'name', OLD.name,
      'expression', OLD.expression,
      'active', OLD.active,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$


-- AFTER INSERT Trigger for core_data_repositories

CREATE TRIGGER trg_core_data_repositories_audit_insert
AFTER INSERT ON core_data_repositories
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_data_repositories',
    NEW.repo_id,
    NULL,
    JSON_OBJECT(
      'repo_id', NEW.repo_id,
      'name', NEW.name,
      'type', NEW.type,
      'connection_info', NEW.connection_info,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger for core_data_repositories

CREATE TRIGGER trg_core_data_repositories_audit_update
AFTER UPDATE ON core_data_repositories
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_data_repositories',
    NEW.repo_id,
    JSON_OBJECT(
      'repo_id', OLD.repo_id,
      'name', OLD.name,
      'type', OLD.type,
      'connection_info', OLD.connection_info,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'repo_id', NEW.repo_id,
      'name', NEW.name,
      'type', NEW.type,
      'connection_info', NEW.connection_info,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger for core_data_repositories

CREATE TRIGGER trg_core_data_repositories_audit_delete
AFTER DELETE ON core_data_repositories
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_data_repositories',
    OLD.repo_id,
    JSON_OBJECT(
      'repo_id', OLD.repo_id,
      'name', OLD.name,
      'type', OLD.type,
      'connection_info', OLD.connection_info,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$


-- AFTER INSERT Trigger for core_scan_jobs

CREATE TRIGGER trg_core_scan_jobs_audit_insert
AFTER INSERT ON core_scan_jobs
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_scan_jobs',
    NEW.job_id,
    NULL,
    JSON_OBJECT(
      'job_id', NEW.job_id,
      'repo_id', NEW.repo_id,
      'started_at', NEW.started_at,
      'finished_at', NEW.finished_at,
      'status', NEW.status,
      'summary', NEW.summary,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger for core_scan_jobs

CREATE TRIGGER trg_core_scan_jobs_audit_update
AFTER UPDATE ON core_scan_jobs
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_scan_jobs',
    NEW.job_id,
    JSON_OBJECT(
      'job_id', OLD.job_id,
      'repo_id', OLD.repo_id,
      'started_at', OLD.started_at,
      'finished_at', OLD.finished_at,
      'status', OLD.status,
      'summary', OLD.summary,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'job_id', NEW.job_id,
      'repo_id', NEW.repo_id,
      'started_at', NEW.started_at,
      'finished_at', NEW.finished_at,
      'status', NEW.status,
      'summary', NEW.summary,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger for core_scan_jobs

CREATE TRIGGER trg_core_scan_jobs_audit_delete
AFTER DELETE ON core_scan_jobs
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_scan_jobs',
    OLD.job_id,
    JSON_OBJECT(
      'job_id', OLD.job_id,
      'repo_id', OLD.repo_id,
      'started_at', OLD.started_at,
      'finished_at', OLD.finished_at,
      'status', OLD.status,
      'summary', OLD.summary,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$


-- AFTER INSERT Trigger for core_scan_results

CREATE TRIGGER trg_core_scan_results_audit_insert
AFTER INSERT ON core_scan_results
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_scan_results',
    NEW.result_id,
    NULL,
    JSON_OBJECT(
      'result_id', NEW.result_id,
      'job_id', NEW.job_id,
      'rule_id', NEW.rule_id,
      'object_path', NEW.object_path,
      'details', NEW.details,
      'detected_at', NEW.detected_at,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger for core_scan_results

CREATE TRIGGER trg_core_scan_results_audit_update
AFTER UPDATE ON core_scan_results
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_scan_results',
    NEW.result_id,
    JSON_OBJECT(
      'result_id', OLD.result_id,
      'job_id', OLD.job_id,
      'rule_id', OLD.rule_id,
      'object_path', OLD.object_path,
      'details', OLD.details,
      'detected_at', OLD.detected_at,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'result_id', NEW.result_id,
      'job_id', NEW.job_id,
      'rule_id', NEW.rule_id,
      'object_path', NEW.object_path,
      'details', NEW.details,
      'detected_at', NEW.detected_at,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger for core_scan_results

CREATE TRIGGER trg_core_scan_results_audit_delete
AFTER DELETE ON core_scan_results
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_scan_results',
    OLD.result_id,
    JSON_OBJECT(
      'result_id', OLD.result_id,
      'job_id', OLD.job_id,
      'rule_id', OLD.rule_id,
      'object_path', OLD.object_path,
      'details', OLD.details,
      'detected_at', OLD.detected_at,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$


-- AFTER INSERT Trigger

CREATE TRIGGER trg_core_anonymization_tasks_audit_insert
AFTER INSERT ON core_anonymization_tasks
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_anonymization_tasks',
    NEW.task_id,
    NULL,
    JSON_OBJECT(
      'task_id', NEW.task_id,
      'result_id', NEW.result_id,
      'method', NEW.method,
      'parameters', NEW.parameters,
      'executed_at', NEW.executed_at,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger

CREATE TRIGGER trg_core_anonymization_tasks_audit_update
AFTER UPDATE ON core_anonymization_tasks
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_anonymization_tasks',
    NEW.task_id,
    JSON_OBJECT(
      'task_id', OLD.task_id,
      'result_id', OLD.result_id,
      'method', OLD.method,
      'parameters', OLD.parameters,
      'executed_at', OLD.executed_at,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'task_id', NEW.task_id,
      'result_id', NEW.result_id,
      'method', NEW.method,
      'parameters', NEW.parameters,
      'executed_at', NEW.executed_at,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger

CREATE TRIGGER trg_core_anonymization_tasks_audit_delete
AFTER DELETE ON core_anonymization_tasks
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_anonymization_tasks',
    OLD.task_id,
    JSON_OBJECT(
      'task_id', OLD.task_id,
      'result_id', OLD.result_id,
      'method', OLD.method,
      'parameters', OLD.parameters,
      'executed_at', OLD.executed_at,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$


-- AFTER INSERT Trigger

CREATE TRIGGER trg_core_encryption_keys_audit_insert
AFTER INSERT ON core_encryption_keys
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_encryption_keys',
    NEW.key_id,
    NULL,
    JSON_OBJECT(
      'key_id', NEW.key_id,
      'key_identifier', NEW.key_identifier,
      'algorithm', NEW.algorithm,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger

CREATE TRIGGER trg_core_encryption_keys_audit_update
AFTER UPDATE ON core_encryption_keys
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_encryption_keys',
    NEW.key_id,
    JSON_OBJECT(
      'key_id', OLD.key_id,
      'key_identifier', OLD.key_identifier,
      'algorithm', OLD.algorithm,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'key_id', NEW.key_id,
      'key_identifier', NEW.key_identifier,
      'algorithm', NEW.algorithm,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger

CREATE TRIGGER trg_core_encryption_keys_audit_delete
AFTER DELETE ON core_encryption_keys
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_encryption_keys',
    OLD.key_id,
    JSON_OBJECT(
      'key_id', OLD.key_id,
      'key_identifier', OLD.key_identifier,
      'algorithm', OLD.algorithm,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$



-- AFTER INSERT Trigger

CREATE TRIGGER trg_core_reports_audit_insert
AFTER INSERT ON core_reports
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_reports',
    NEW.report_id,
    NULL,
    JSON_OBJECT(
      'report_id', NEW.report_id,
      'name', NEW.name,
      'created_by', NEW.created_by,
      'parameters', NEW.parameters,
      'report_data', TO_BASE64(NEW.report_data),
      'properties', NEW.properties,
      'created_at', NEW.created_at,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger

CREATE TRIGGER trg_core_reports_audit_update
AFTER UPDATE ON core_reports
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'UPDATE',
    'core_reports',
    NEW.report_id,
    JSON_OBJECT(
      'report_id', OLD.report_id,
      'name', OLD.name,
      'created_by', OLD.created_by,
      'parameters', OLD.parameters,
      'report_data', TO_BASE64(OLD.report_data),
      'properties', OLD.properties,
      'created_at', OLD.created_at,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'report_id', NEW.report_id,
      'name', NEW.name,
      'created_by', NEW.created_by,
      'parameters', NEW.parameters,
      'report_data', TO_BASE64(NEW.report_data),
      'properties', NEW.properties,
      'created_at', NEW.created_at,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger

CREATE TRIGGER trg_core_reports_audit_delete
AFTER DELETE ON core_reports
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.created_by,
    'DELETE',
    'core_reports',
    OLD.report_id,
    JSON_OBJECT(
      'report_id', OLD.report_id,
      'name', OLD.name,
      'created_by', OLD.created_by,
      'parameters', OLD.parameters,
      'report_data', TO_BASE64(OLD.report_data),
      'properties', OLD.properties,
      'created_at', OLD.created_at,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$



-- AFTER INSERT Trigger

CREATE TRIGGER trg_core_risk_predictions_audit_insert
AFTER INSERT ON core_risk_predictions
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_risk_predictions',
    NEW.prediction_id,
    NULL,
    JSON_OBJECT(
      'prediction_id', NEW.prediction_id,
      'job_id', NEW.job_id,
      'predicted_at', NEW.predicted_at,
      'risk_score', NEW.risk_score,
      'factors', NEW.factors,
      'properties', NEW.properties,
      'created_by', NEW.created_by
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger

CREATE TRIGGER trg_core_risk_predictions_audit_update
AFTER UPDATE ON core_risk_predictions
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'UPDATE',
    'core_risk_predictions',
    NEW.prediction_id,
    JSON_OBJECT(
      'prediction_id', OLD.prediction_id,
      'job_id', OLD.job_id,
      'predicted_at', OLD.predicted_at,
      'risk_score', OLD.risk_score,
      'factors', OLD.factors,
      'properties', OLD.properties,
      'created_by', OLD.created_by
    ),
    JSON_OBJECT(
      'prediction_id', NEW.prediction_id,
      'job_id', NEW.job_id,
      'predicted_at', NEW.predicted_at,
      'risk_score', NEW.risk_score,
      'factors', NEW.factors,
      'properties', NEW.properties,
      'created_by', NEW.created_by
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger

CREATE TRIGGER trg_core_risk_predictions_audit_delete
AFTER DELETE ON core_risk_predictions
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.created_by,
    'DELETE',
    'core_risk_predictions',
    OLD.prediction_id,
    JSON_OBJECT(
      'prediction_id', OLD.prediction_id,
      'job_id', OLD.job_id,
      'predicted_at', OLD.predicted_at,
      'risk_score', OLD.risk_score,
      'factors', OLD.factors,
      'properties', OLD.properties,
      'created_by', OLD.created_by
    ),
    NULL,
    NOW()
  );
END$$


-- AFTER INSERT Trigger

CREATE TRIGGER trg_core_workflows_audit_insert
AFTER INSERT ON core_workflows
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_workflows',
    NEW.workflow_id,
    NULL,
    JSON_OBJECT(
      'workflow_id', NEW.workflow_id,
      'name', NEW.name,
      'description', NEW.description,
      'active', NEW.active,
      'settings', NEW.settings,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger

CREATE TRIGGER trg_core_workflows_audit_update
AFTER UPDATE ON core_workflows
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_workflows',
    NEW.workflow_id,
    JSON_OBJECT(
      'workflow_id', OLD.workflow_id,
      'name', OLD.name,
      'description', OLD.description,
      'active', OLD.active,
      'settings', OLD.settings,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'workflow_id', NEW.workflow_id,
      'name', NEW.name,
      'description', NEW.description,
      'active', NEW.active,
      'settings', NEW.settings,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger

CREATE TRIGGER trg_core_workflows_audit_delete
AFTER DELETE ON core_workflows
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_workflows',
    OLD.workflow_id,
    JSON_OBJECT(
      'workflow_id', OLD.workflow_id,
      'name', OLD.name,
      'description', OLD.description,
      'active', OLD.active,
      'settings', OLD.settings,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$


-- AFTER INSERT Trigger

CREATE TRIGGER trg_core_workflow_triggers_audit_insert
AFTER INSERT ON core_workflow_triggers
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_workflow_triggers',
    NEW.trigger_id,
    NULL,
    JSON_OBJECT(
      'trigger_id', NEW.trigger_id,
      'workflow_id', NEW.workflow_id,
      'trigger_type', NEW.trigger_type,
      'trigger_params', NEW.trigger_params,
      'active', NEW.active,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger

CREATE TRIGGER trg_core_workflow_triggers_audit_update
AFTER UPDATE ON core_workflow_triggers
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_workflow_triggers',
    NEW.trigger_id,
    JSON_OBJECT(
      'trigger_id', OLD.trigger_id,
      'workflow_id', OLD.workflow_id,
      'trigger_type', OLD.trigger_type,
      'trigger_params', OLD.trigger_params,
      'active', OLD.active,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'trigger_id', NEW.trigger_id,
      'workflow_id', NEW.workflow_id,
      'trigger_type', NEW.trigger_type,
      'trigger_params', NEW.trigger_params,
      'active', NEW.active,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger

CREATE TRIGGER trg_core_workflow_triggers_audit_delete
AFTER DELETE ON core_workflow_triggers
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_workflow_triggers',
    OLD.trigger_id,
    JSON_OBJECT(
      'trigger_id', OLD.trigger_id,
      'workflow_id', OLD.workflow_id,
      'trigger_type', OLD.trigger_type,
      'trigger_params', OLD.trigger_params,
      'active', OLD.active,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$


-- AFTER INSERT Trigger

CREATE TRIGGER trg_core_workflow_steps_audit_insert
AFTER INSERT ON core_workflow_steps
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_workflow_steps',
    NEW.step_id,
    NULL,
    JSON_OBJECT(
      'step_id', NEW.step_id,
      'workflow_id', NEW.workflow_id,
      'sequence', NEW.sequence,
      'action_type', NEW.action_type,
      'parameters', NEW.parameters,
      'settings', NEW.settings,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger

CREATE TRIGGER trg_core_workflow_steps_audit_update
AFTER UPDATE ON core_workflow_steps
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_workflow_steps',
    NEW.step_id,
    JSON_OBJECT(
      'step_id', OLD.step_id,
      'workflow_id', OLD.workflow_id,
      'sequence', OLD.sequence,
      'action_type', OLD.action_type,
      'parameters', OLD.parameters,
      'settings', OLD.settings,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'step_id', NEW.step_id,
      'workflow_id', NEW.workflow_id,
      'sequence', NEW.sequence,
      'action_type', NEW.action_type,
      'parameters', NEW.parameters,
      'settings', NEW.settings,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger

CREATE TRIGGER trg_core_workflow_steps_audit_delete
AFTER DELETE ON core_workflow_steps
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_workflow_steps',
    OLD.step_id,
    JSON_OBJECT(
      'step_id', OLD.step_id,
      'workflow_id', OLD.workflow_id,
      'sequence', OLD.sequence,
      'action_type', OLD.action_type,
      'parameters', OLD.parameters,
      'settings', OLD.settings,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$


-- AFTER INSERT Trigger

CREATE TRIGGER trg_core_workflow_instances_audit_insert
AFTER INSERT ON core_workflow_instances
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_workflow_instances',
    NEW.instance_id,
    NULL,
    JSON_OBJECT(
      'instance_id', NEW.instance_id,
      'workflow_id', NEW.workflow_id,
      'status', NEW.status,
      'started_at', NEW.started_at,
      'completed_at', NEW.completed_at,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger

CREATE TRIGGER trg_core_workflow_instances_audit_update
AFTER UPDATE ON core_workflow_instances
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.updated_by,
    'UPDATE',
    'core_workflow_instances',
    NEW.instance_id,
    JSON_OBJECT(
      'instance_id', OLD.instance_id,
      'workflow_id', OLD.workflow_id,
      'status', OLD.status,
      'started_at', OLD.started_at,
      'completed_at', OLD.completed_at,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'instance_id', NEW.instance_id,
      'workflow_id', NEW.workflow_id,
      'status', NEW.status,
      'started_at', NEW.started_at,
      'completed_at', NEW.completed_at,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_by', NEW.updated_by,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger

CREATE TRIGGER trg_core_workflow_instances_audit_delete
AFTER DELETE ON core_workflow_instances
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.updated_by,
    'DELETE',
    'core_workflow_instances',
    OLD.instance_id,
    JSON_OBJECT(
      'instance_id', OLD.instance_id,
      'workflow_id', OLD.workflow_id,
      'status', OLD.status,
      'started_at', OLD.started_at,
      'completed_at', OLD.completed_at,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_by', OLD.updated_by,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$


-- AFTER INSERT Trigger

CREATE TRIGGER trg_core_consent_records_audit_insert
AFTER INSERT ON core_consent_records
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NULL,
    'INSERT',
    'core_consent_records',
    NEW.consent_id,
    NULL,
    JSON_OBJECT(
      'consent_id', NEW.consent_id,
      'subject_id', NEW.subject_id,
      'data_type', NEW.data_type,
      'granted_at', NEW.granted_at,
      'revoked_at', NEW.revoked_at,
      'properties', NEW.properties
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger

CREATE TRIGGER trg_core_consent_records_audit_update
AFTER UPDATE ON core_consent_records
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NULL,
    'UPDATE',
    'core_consent_records',
    NEW.consent_id,
    JSON_OBJECT(
      'consent_id', OLD.consent_id,
      'subject_id', OLD.subject_id,
      'data_type', OLD.data_type,
      'granted_at', OLD.granted_at,
      'revoked_at', OLD.revoked_at,
      'properties', OLD.properties
    ),
    JSON_OBJECT(
      'consent_id', NEW.consent_id,
      'subject_id', NEW.subject_id,
      'data_type', NEW.data_type,
      'granted_at', NEW.granted_at,
      'revoked_at', NEW.revoked_at,
      'properties', NEW.properties
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger

CREATE TRIGGER trg_core_consent_records_audit_delete
AFTER DELETE ON core_consent_records
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NULL,
    'DELETE',
    'core_consent_records',
    OLD.consent_id,
    JSON_OBJECT(
      'consent_id', OLD.consent_id,
      'subject_id', OLD.subject_id,
      'data_type', OLD.data_type,
      'granted_at', OLD.granted_at,
      'revoked_at', OLD.revoked_at,
      'properties', OLD.properties
    ),
    NULL,
    NOW()
  );
END$$



-- AFTER INSERT Trigger

CREATE TRIGGER trg_core_retention_policies_audit_insert
AFTER INSERT ON core_retention_policies
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_retention_policies',
    NEW.policy_id,
    NULL,
    JSON_OBJECT(
      'policy_id', NEW.policy_id,
      'name', NEW.name,
      'description', NEW.description,
      'retention_days', NEW.retention_days,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger

CREATE TRIGGER trg_core_retention_policies_audit_update
AFTER UPDATE ON core_retention_policies
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'UPDATE',
    'core_retention_policies',
    NEW.policy_id,
    JSON_OBJECT(
      'policy_id', OLD.policy_id,
      'name', OLD.name,
      'description', OLD.description,
      'retention_days', OLD.retention_days,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at
    ),
    JSON_OBJECT(
      'policy_id', NEW.policy_id,
      'name', NEW.name,
      'description', NEW.description,
      'retention_days', NEW.retention_days,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger

CREATE TRIGGER trg_core_retention_policies_audit_delete
AFTER DELETE ON core_retention_policies
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.created_by,
    'DELETE',
    'core_retention_policies',
    OLD.policy_id,
    JSON_OBJECT(
      'policy_id', OLD.policy_id,
      'name', OLD.name,
      'description', OLD.description,
      'retention_days', OLD.retention_days,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at
    ),
    NULL,
    NOW()
  );
END$$



-- AFTER INSERT Trigger

CREATE TRIGGER trg_core_integrations_audit_insert
AFTER INSERT ON core_integrations
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'INSERT',
    'core_integrations',
    NEW.integration_id,
    NULL,
    JSON_OBJECT(
      'integration_id', NEW.integration_id,
      'name', NEW.name,
      'config', NEW.config,
      'enabled', NEW.enabled,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER UPDATE Trigger

CREATE TRIGGER trg_core_integrations_audit_update
AFTER UPDATE ON core_integrations
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    NEW.created_by,
    'UPDATE',
    'core_integrations',
    NEW.integration_id,
    JSON_OBJECT(
      'integration_id', OLD.integration_id,
      'name', OLD.name,
      'config', OLD.config,
      'enabled', OLD.enabled,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_at', OLD.updated_at
    ),
    JSON_OBJECT(
      'integration_id', NEW.integration_id,
      'name', NEW.name,
      'config', NEW.config,
      'enabled', NEW.enabled,
      'properties', NEW.properties,
      'created_by', NEW.created_by,
      'created_at', NEW.created_at,
      'updated_at', NEW.updated_at
    ),
    NOW()
  );
END$$


-- AFTER DELETE Trigger

CREATE TRIGGER trg_core_integrations_audit_delete
AFTER DELETE ON core_integrations
FOR EACH ROW
BEGIN
  INSERT INTO core_audit_logs (
    user_id,
    action,
    target_table,
    target_id,
    before_state,
    after_state,
    occurred_at
  ) VALUES (
    OLD.created_by,
    'DELETE',
    'core_integrations',
    OLD.integration_id,
    JSON_OBJECT(
      'integration_id', OLD.integration_id,
      'name', OLD.name,
      'config', OLD.config,
      'enabled', OLD.enabled,
      'properties', OLD.properties,
      'created_by', OLD.created_by,
      'created_at', OLD.created_at,
      'updated_at', OLD.updated_at
    ),
    NULL,
    NOW()
  );
END$$
DELIMITER ;