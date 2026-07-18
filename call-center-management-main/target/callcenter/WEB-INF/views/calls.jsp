<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Call Logging</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>

<div class="container">
    <h1>Call Logging</h1>
    <p>
        <a href="${pageContext.request.contextPath}/agents">Agents</a> |
        <a href="${pageContext.request.contextPath}/customers">Customers</a>
        <a href="${pageContext.request.contextPath}/calls">Calls</a> |
            <a href="${pageContext.request.contextPath}/tickets">Tickets</a> |
            <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
    </p>

    <h2>Log a New Call</h2>
    <form action="${pageContext.request.contextPath}/calls" method="post" class="agent-form">
        <input type="hidden" name="action" value="add" />

        <select name="customerId" required>
            <option value="">-- Select Customer --</option>
            <c:forEach var="cu" items="${customers}">
                <option value="${cu.id}">${cu.name}</option>
            </c:forEach>
        </select>

        <select name="agentId" required>
            <option value="">-- Select Agent --</option>
            <c:forEach var="ag" items="${agents}">
                <option value="${ag.id}">${ag.name}</option>
            </c:forEach>
        </select>

        <select name="callType">
            <option value="INBOUND">INBOUND</option>
            <option value="OUTBOUND">OUTBOUND</option>
        </select>

        <select name="status">
            <option value="ANSWERED">ANSWERED</option>
            <option value="MISSED">MISSED</option>
            <option value="DROPPED">DROPPED</option>
        </select>

        <button type="submit">Log Call</button>
    </form>

    <h2>Call History</h2>
    <table class="agent-table">
        <tr>
            <th>ID</th>
            <th>Customer</th>
            <th>Agent</th>
            <th>Type</th>
            <th>Status</th>
            <th>Time</th>
            <th>Action</th>
        </tr>
        <c:forEach var="call" items="${calls}">
            <tr>
                <td>${call.id}</td>
                <td>${call.customerName}</td>
                <td>${call.agentName}</td>
                <td>${call.callType}</td>
                <td>${call.status}</td>
                <td>${call.callTime}</td>
                <td>
                    <form action="${pageContext.request.contextPath}/calls" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="delete" />
                        <input type="hidden" name="id" value="${call.id}" />
                        <button type="submit" class="delete-btn">Delete</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>

</body>
</html>