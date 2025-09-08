package com.samvida.labs.repository;

import com.samvida.labs.entity.UserRole;
import com.samvida.labs.entity.UserRoleId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface UserRoleRepository extends JpaRepository<UserRole, UserRoleId> {}