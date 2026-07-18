package com.callcenter.dao;

import com.callcenter.model.Ticket;
import com.callcenter.util.DBConnection;

import java.sql.*;
        import java.util.ArrayList;
import java.util.List;

public class TicketDAO {

    public void createTableIfNotExists() {
        String sql = "CREATE TABLE IF NOT EXISTS tickets (" +
                "id BIGINT AUTO_INCREMENT PRIMARY KEY, " +
                "call_id BIGINT NOT NULL, " +
                "subject VARCHAR(255) NOT NULL, " +
                "description VARCHAR(1000), " +
                "status VARCHAR(50) DEFAULT 'OPEN', " +
                "priority VARCHAR(20) DEFAULT 'MEDIUM', " +
                "created_at DATETIME DEFAULT CURRENT_TIMESTAMP, " +
                "FOREIGN KEY (call_id) REFERENCES calls(id))";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement()) {
            stmt.execute(sql);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Ticket> getAllTickets() {
        List<Ticket> tickets = new ArrayList<>();
        String sql = "SELECT t.id, t.call_id, cu.name AS customer_name, t.subject, " +
                "t.description, t.status, t.priority, t.created_at " +
                "FROM tickets t " +
                "JOIN calls c ON t.call_id = c.id " +
                "JOIN customers cu ON c.customer_id = cu.id " +
                "ORDER BY t.created_at DESC";

        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                tickets.add(new Ticket(
                        rs.getLong("id"),
                        rs.getLong("call_id"),
                        rs.getString("customer_name"),
                        rs.getString("subject"),
                        rs.getString("description"),
                        rs.getString("status"),
                        rs.getString("priority"),
                        rs.getString("created_at")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tickets;
    }

    public void addTicket(Ticket ticket) {
        String sql = "INSERT INTO tickets (call_id, subject, description, status, priority) " +
                "VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, ticket.getCallId());
            ps.setString(2, ticket.getSubject());
            ps.setString(3, ticket.getDescription());
            ps.setString(4, ticket.getStatus());
            ps.setString(5, ticket.getPriority());
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updateStatus(Long id, String status) {
        String sql = "UPDATE tickets SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setLong(2, id);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteTicket(Long id) {
        String sql = "DELETE FROM tickets WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, id);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
