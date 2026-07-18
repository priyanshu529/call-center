package com.callcenter.model;

public class Call {

    private Long id;
    private Long customerId;
    private Long agentId;
    private String customerName; // for display, joined from customers table
    private String agentName;    // for display, joined from agents table
    private String callType;     // INBOUND, OUTBOUND
    private String status;       // ANSWERED, MISSED, DROPPED
    private String callTime;     // simple string timestamp for now

    public Call() {}

    public Call(Long id, Long customerId, Long agentId, String customerName,
                String agentName, String callType, String status, String callTime) {
        this.id = id;
        this.customerId = customerId;
        this.agentId = agentId;
        this.customerName = customerName;
        this.agentName = agentName;
        this.callType = callType;
        this.status = status;
        this.callTime = callTime;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getCustomerId() { return customerId; }
    public void setCustomerId(Long customerId) { this.customerId = customerId; }

    public Long getAgentId() { return agentId; }
    public void setAgentId(Long agentId) { this.agentId = agentId; }

    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }

    public String getAgentName() { return agentName; }
    public void setAgentName(String agentName) { this.agentName = agentName; }

    public String getCallType() { return callType; }
    public void setCallType(String callType) { this.callType = callType; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getCallTime() { return callTime; }
    public void setCallTime(String callTime) { this.callTime = callTime; }
}