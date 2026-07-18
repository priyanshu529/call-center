package com.callcenter.servlet;

import com.callcenter.dao.AgentDAO;
import com.callcenter.dao.CallDAO;
import com.callcenter.dao.CustomerDAO;
import com.callcenter.model.Call;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/calls")
public class CallServlet extends HttpServlet {

    private CallDAO callDAO = new CallDAO();
    private AgentDAO agentDAO = new AgentDAO();
    private CustomerDAO customerDAO = new CustomerDAO();

    @Override
    public void init() throws ServletException {
        callDAO.createTableIfNotExists();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("calls", callDAO.getAllCalls());
        request.setAttribute("agents", agentDAO.getAllAgents());
        request.setAttribute("customers", customerDAO.getAllCustomers());
        request.getRequestDispatcher("/WEB-INF/views/calls.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            Long id = Long.parseLong(request.getParameter("id"));
            callDAO.deleteCall(id);
        } else {
            Call call = new Call();
            call.setCustomerId(Long.parseLong(request.getParameter("customerId")));
            call.setAgentId(Long.parseLong(request.getParameter("agentId")));
            call.setCallType(request.getParameter("callType"));
            call.setStatus(request.getParameter("status"));
            callDAO.addCall(call);
        }

        response.sendRedirect(request.getContextPath() + "/calls");
    }
}
