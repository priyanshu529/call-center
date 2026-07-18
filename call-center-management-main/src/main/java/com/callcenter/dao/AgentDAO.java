

package com.callcenter.dao;

import com.callcenter.model.Agent;
import com.callcenter.util.DBConnection;

import java.sql.*;
        import java.util.ArrayList;
import java.util.List;

public class AgentDAO {

    // Create table if not exists (call once, or run manually in MySQL Workbench)
    public void createTableIfNotExists() {
        String sql = "CREATE TABLE IF NOT EXISTS agents (" +
                "id BIGINT AUTO_INCREMENT PRIMARY KEY, " +
                "name VARCHAR(255) NOT NULL, " +
                "email VARCHAR(255) NOT NULL UNIQUE, " +
                "department VARCHAR(255), " +
                "status VARCHAR(50))";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement()) {
            stmt.execute(sql);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Agent> getAllAgents() {
        List<Agent> agents = new ArrayList<>();
        String sql = "SELECT * FROM agents";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Agent agent = new Agent(
                        rs.getLong("id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("department"),
                        rs.getString("status")
                );
                agents.add(agent);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return agents;
    }

    public void addAgent(Agent agent) {
        String sql = "INSERT INTO agents (name, email, department, status) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, agent.getName());
            ps.setString(2, agent.getEmail());
            ps.setString(3, agent.getDepartment());
            ps.setString(4, agent.getStatus());
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteAgent(Long id) {
        String sql = "DELETE FROM agents WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, id);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
