package com.callcenter.servlet;

import com.callcenter.dao.AgentDAO;
import com.callcenter.dao.CallDAO;
import com.callcenter.dao.CustomerDAO;
import com.callcenter.dao.TicketDAO;
import com.callcenter.model.Agent;
import com.callcenter.model.Call;
import com.callcenter.model.Ticket;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private AgentDAO agentDAO = new AgentDAO();
    private CustomerDAO customerDAO = new CustomerDAO();
    private CallDAO callDAO = new CallDAO();
    private TicketDAO ticketDAO = new TicketDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Agent> agents = agentDAO.getAllAgents();
        List<Call> calls = callDAO.getAllCalls();
        List<Ticket> tickets = ticketDAO.getAllTickets();

        // Basic counts
        request.setAttribute("totalAgents", agents.size());
        request.setAttribute("totalCustomers", customerDAO.getAllCustomers().size());
        request.setAttribute("totalCalls", calls.size());
        request.setAttribute("totalTickets", tickets.size());

        // Agent status breakdown
        long available = agents.stream().filter(a -> "AVAILABLE".equals(a.getStatus())).count();
        long busy = agents.stream().filter(a -> "BUSY".equals(a.getStatus())).count();
        long offline = agents.stream().filter(a -> "OFFLINE".equals(a.getStatus())).count();
        request.setAttribute("availableCount", available);
        request.setAttribute("busyCount", busy);
        request.setAttribute("offlineCount", offline);

        // Call status breakdown
        long answered = calls.stream().filter(c -> "ANSWERED".equals(c.getStatus())).count();
        long missed = calls.stream().filter(c -> "MISSED".equals(c.getStatus())).count();
        long dropped = calls.stream().filter(c -> "DROPPED".equals(c.getStatus())).count();
        request.setAttribute("answeredCount", answered);
        request.setAttribute("missedCount", missed);
        request.setAttribute("droppedCount", dropped);

        // Ticket status breakdown
        long open = tickets.stream().filter(t -> "OPEN".equals(t.getStatus())).count();
        long inProgress = tickets.stream().filter(t -> "IN_PROGRESS".equals(t.getStatus())).count();
        long resolved = tickets.stream().filter(t -> "RESOLVED".equals(t.getStatus())).count();
        long escalated = tickets.stream().filter(t -> "ESCALATED".equals(t.getStatus())).count();
        request.setAttribute("openCount", open);
        request.setAttribute("inProgressCount", inProgress);
        request.setAttribute("resolvedCount", resolved);
        request.setAttribute("escalatedCount", escalated);

        request.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(request, response);
    }
}
