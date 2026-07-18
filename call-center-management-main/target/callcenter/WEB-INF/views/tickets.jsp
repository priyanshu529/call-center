<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Ticket Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>

<div class="container">
    <h1>Ticket Management</h1>
    <p>
        <a href="${pageContext.request.contextPath}/agents">Agents</a> |
        <a href="${pageContext.request.contextPath}/customers">Customers</a> |
        <a href="${pageContext.request.contextPath}/calls">Calls</a> |
        <a href="${pageContext.request.contextPath}/tickets">Tickets</a>
          <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
    </p>

    <h2>Create New Ticket</h2>
    <form action="${pageContext.request.contextPath}/tickets" method="post" class="agent-form">
        <input type="hidden" name="action" value="add" />

        <select name="callId" required>
            <option value="">-- Select Call --</option>
            <c:forEach var="call" items="${calls}">
                <option value="${call.id}">Call #${call.id} - ${call.customerName} (${call.callTime})</option>
            </c:forEach>
        </select>

        <input type="text" name="subject" placeholder="Subject" required />
        <input type="text" name="description" placeholder="Description" />

        <select name="priority">
            <option value="LOW">LOW</option>
            <option value="MEDIUM" selected>MEDIUM</option>
            <option value="HIGH">HIGH</option>
        </select>

        <button type="submit">Create Ticket</button>
    </form>

    <h2>All Tickets</h2>
    <table class="agent-table">
        <tr>
            <th>ID</th>
            <th>Customer</th>
            <th>Subject</th>
            <th>Priority</th>
            <th>Status</th>
            <th>Created</th>
            <th>Action</th>
        </tr>
        <c:forEach var="ticket" items="${tickets}">
            <tr>
                <td>${ticket.id}</td>
                <td>${ticket.customerName}</td>
                <td>${ticket.subject}</td>
                <td>${ticket.priority}</td>
                <td>
                    <form action="${pageContext.request.contextPath}/tickets" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="updateStatus" />
                        <input type="hidden" name="id" value="${ticket.id}" />
                        <select name="status" onchange="this.form.submit()">
                            <option value="OPEN" ${ticket.status == 'OPEN' ? 'selected' : ''}>OPEN</option>
                            <option value="IN_PROGRESS" ${ticket.status == 'IN_PROGRESS' ? 'selected' : ''}>IN_PROGRESS</option>
                            <option value="RESOLVED" ${ticket.status == 'RESOLVED' ? 'selected' : ''}>RESOLVED</option>
                            <option value="ESCALATED" ${ticket.status == 'ESCALATED' ? 'selected' : ''}>ESCALATED</option>
                        </select>
                    </form>
                </td>
                <td>${ticket.createdAt}</td>
                <td>
                    <form action="${pageContext.request.contextPath}/tickets" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="delete" />
                        <input type="hidden" name="id" value="${ticket.id}" />
                        <button type="submit" class="delete-btn">Delete</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>

</body>
</html>