package com.samvida.labs.entity;

import jakarta.persistence.Embeddable;
import java.io.Serializable;
import java.util.Objects;

@Embeddable
public class RolePermissionId implements Serializable {
    private Short roleId;
    private Short permissionId;

    // Getters and Setters
    public Short getRoleId() { return roleId; }
    public void setRoleId(Short roleId) { this.roleId = roleId; }
    public Short getPermissionId() { return permissionId; }
    public void setPermissionId(Short permissionId) { this.permissionId = permissionId; }

    // equals and hashCode
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        RolePermissionId that = (RolePermissionId) o;
        return Objects.equals(roleId, that.roleId) && Objects.equals(permissionId, that.permissionId);
    }
    @Override
    public int hashCode() {
        return Objects.hash(roleId, permissionId);
    }
}
