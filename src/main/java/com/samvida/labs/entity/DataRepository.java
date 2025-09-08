package com.samvida.labs.entity;

import com.vladmihalcea.hibernate.type.json.JsonType;
import jakarta.persistence.*;
import org.hibernate.annotations.Type;
import java.util.Map;

@Entity
@Table(name = "core_data_repositories")
public class DataRepository extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "repo_id")
    private Long repoId;

    @Column(nullable = false)
    private String name;

    @Column(nullable = false)
    private String type; // Mapped as String as requested

    @Type(JsonType.class)
    @Column(name = "connection_info", columnDefinition = "json", nullable = false)
    private Map<String, Object> connectionInfo;

    @Type(JsonType.class)
    @Column(columnDefinition = "json")
    private Map<String, Object> properties;

    // Getters and Setters
    public Long getRepoId() { return repoId; }
    public void setRepoId(Long repoId) { this.repoId = repoId; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    public Map<String, Object> getConnectionInfo() { return connectionInfo; }
    public void setConnectionInfo(Map<String, Object> connectionInfo) { this.connectionInfo = connectionInfo; }
    public Map<String, Object> getProperties() { return properties; }
    public void setProperties(Map<String, Object> properties) { this.properties = properties; }
}
