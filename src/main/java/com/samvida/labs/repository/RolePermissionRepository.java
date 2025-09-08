package com.samvida.labs.repository;

import com.samvida.labs.entity.RolePermission;
import com.samvida.labs.entity.RolePermissionId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface RolePermissionRepository extends JpaRepository<RolePermission, RolePermissionId> {}
