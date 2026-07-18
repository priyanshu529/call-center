package com.callcenter.servlet;

import com.callcenter.dao.CallDAO;
import com.callcenter.dao.TicketDAO;
import com.callcenter.model.Ticket;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/tickets")
public class TicketServlet extends HttpServlet {

    private TicketDAO ticketDAO = new TicketDAO();
    private CallDAO callDAO = new CallDAO();

    @Override
    public void init() throws ServletException {
        ticketDAO.createTableIfNotExists();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("tickets", ticketDAO.getAllTickets());
        request.setAttribute("calls", callDAO.getAllCalls());
        request.getRequestDispatcher("/WEB-INF/views/tickets.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            Long id = Long.parseLong(request.getParameter("id"));
            ticketDAO.deleteTicket(id);
        } else if ("updateStatus".equals(action)) {
            Long id = Long.parseLong(request.getParameter("id"));
            String status = request.getParameter("status");
            ticketDAO.updateStatus(id, status);
        } else {
            Ticket ticket = new Ticket();
            ticket.setCallId(Long.parseLong(request.getParameter("callId")));
            ticket.setSubject(request.getParameter("subject"));
            ticket.setDescription(request.getParameter("description"));
            ticket.setStatus("OPEN");
            ticket.setPriority(request.getParameter("priority"));
            ticketDAO.addTicket(ticket);
        }

        response.sendRedirect(request.getContextPath() + "/tickets");
    }
}
