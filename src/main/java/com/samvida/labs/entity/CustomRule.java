package com.samvida.labs.entity;

import com.vladmihalcea.hibernate.type.json.JsonType;
import jakarta.persistence.*;
import org.hibernate.annotations.Type;
import java.util.Map;

@Entity
@Table(name = "core_custom_rules")
public class CustomRule extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "custom_rule_id")
    private Long customRuleId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "base_rule_id")
    private ComplianceRule baseRule;

    @Column(nullable = false)
    private String name;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String expression;

    @Column(nullable = false)
    private Boolean active;

    @Type(JsonType.class)
    @Column(columnDefinition = "json")
    private Map<String, Object> properties;

    // Getters and Setters
    public Long getCustomRuleId() { return customRuleId; }
    public void setCustomRuleId(Long customRuleId) { this.customRuleId = customRuleId; }
    public ComplianceRule getBaseRule() { return baseRule; }
    public void setBaseRule(ComplianceRule baseRule) { this.baseRule = baseRule; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getExpression() { return expression; }
    public void setExpression(String expression) { this.expression = expression; }
    public Boolean getActive() { return active; }
    public void setActive(Boolean active) { this.active = active; }
    public Map<String, Object> getProperties() { return properties; }
    public void setProperties(Map<String, Object> properties) { this.properties = properties; }
}
