package com.callcenter.model;

public class Ticket {

    private Long id;
    private Long callId;
    private String customerName; // joined for display
    private String subject;
    private String description;
    private String status;   // OPEN, IN_PROGRESS, RESOLVED, ESCALATED
    private String priority; // LOW, MEDIUM, HIGH
    private String createdAt;

    public Ticket() {}

    public Ticket(Long id, Long callId, String customerName, String subject,
                  String description, String status, String priority, String createdAt) {
        this.id = id;
        this.callId = callId;
        this.customerName = customerName;
        this.subject = subject;
        this.description = description;
        this.status = status;
        this.priority = priority;
        this.createdAt = createdAt;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getCallId() { return callId; }
    public void setCallId(Long callId) { this.callId = callId; }

    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }

    public String getSubject() { return subject; }
    public void setSubject(String subject) { this.subject = subject; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getPriority() { return priority; }
    public void setPriority(String priority) { this.priority = priority; }

    public String getCreatedAt() { return createdAt; }
    public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }
}
