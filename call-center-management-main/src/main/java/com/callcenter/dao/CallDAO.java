package com.callcenter.dao;

import com.callcenter.model.Call;
import com.callcenter.util.DBConnection;

import java.sql.*;
        import java.util.ArrayList;
import java.util.List;

public class CallDAO {

    public void createTableIfNotExists() {
        String sql = "CREATE TABLE IF NOT EXISTS calls (" +
                "id BIGINT AUTO_INCREMENT PRIMARY KEY, " +
                "customer_id BIGINT NOT NULL, " +
                "agent_id BIGINT NOT NULL, " +
                "call_type VARCHAR(20), " +
                "status VARCHAR(20), " +
                "call_time DATETIME DEFAULT CURRENT_TIMESTAMP, " +
                "FOREIGN KEY (customer_id) REFERENCES customers(id), " +
                "FOREIGN KEY (agent_id) REFERENCES agents(id))";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement()) {
            stmt.execute(sql);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Joins with customers and agents tables to get readable names
    public List<Call> getAllCalls() {
        List<Call> calls = new ArrayList<>();
        String sql = "SELECT c.id, c.customer_id, c.agent_id, cu.name AS customer_name, " +
                "ag.name AS agent_name, c.call_type, c.status, c.call_time " +
                "FROM calls c " +
                "JOIN customers cu ON c.customer_id = cu.id " +
                "JOIN agents ag ON c.agent_id = ag.id " +
                "ORDER BY c.call_time DESC";

        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                calls.add(new Call(
                        rs.getLong("id"),
                        rs.getLong("customer_id"),
                        rs.getLong("agent_id"),
                        rs.getString("customer_name"),
                        rs.getString("agent_name"),
                        rs.getString("call_type"),
                        rs.getString("status"),
                        rs.getString("call_time")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return calls;
    }

    public void addCall(Call call) {
        String sql = "INSERT INTO calls (customer_id, agent_id, call_type, status) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, call.getCustomerId());
            ps.setLong(2, call.getAgentId());
            ps.setString(3, call.getCallType());
            ps.setString(4, call.getStatus());
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteCall(Long id) {
        String sql = "DELETE FROM calls WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, id);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
