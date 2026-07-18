package com.callcenter.servlet;

import com.callcenter.dao.AgentDAO;
import com.callcenter.model.Agent;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/agents")
public class AgentServlet extends HttpServlet {

    private AgentDAO agentDAO = new AgentDAO();

    @Override
    public void init() throws ServletException {
        agentDAO.createTableIfNotExists();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Agent> agents = agentDAO.getAllAgents();
        request.setAttribute("agents", agents);
        request.getRequestDispatcher("/WEB-INF/views/agents.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            Long id = Long.parseLong(request.getParameter("id"));
            agentDAO.deleteAgent(id);
        } else {
            Agent agent = new Agent();
            agent.setName(request.getParameter("name"));
            agent.setEmail(request.getParameter("email"));
            agent.setDepartment(request.getParameter("department"));
            agent.setStatus(request.getParameter("status"));
            agentDAO.addAgent(agent);
        }

        response.sendRedirect(request.getContextPath() + "/agents");
    }
}
