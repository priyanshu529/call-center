<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Tickets — Call Center</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>

<aside class="sidebar">
    <div class="sidebar-logo">
        <span>&#9742; CallCenter</span>
        <small>Management System</small>
    </div>
    <nav>
        <a href="${pageContext.request.contextPath}/dashboard">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/></svg>
            Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/agents">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
            Agents
        </a>
        <a href="${pageContext.request.contextPath}/customers">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
            Customers
        </a>
        <a href="${pageContext.request.contextPath}/calls">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07A19.5 19.5 0 0 1 4.69 12 19.79 19.79 0 0 1 1.62 3.36 2 2 0 0 1 3.59 1h3a2 2 0 0 1 2 1.72c.127.96.361 1.903.7 2.81a2 2 0 0 1-.45 2.11L7.91 8.57a16 16 0 0 0 6.29 6.29l1.14-.95a2 2 0 0 1 2.11-.45c.907.339 1.85.573 2.81.7A2 2 0 0 1 22 16.92z"/></svg>
            Calls
        </a>
        <a href="${pageContext.request.contextPath}/tickets" class="active">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/><polyline points="10 9 9 9 8 9"/></svg>
            Tickets
        </a>
    </nav>
    <div class="sidebar-footer">v1.0.0</div>
</aside>

<div class="main">
    <div class="topbar">
        <h1>Tickets</h1>
        <span class="topbar-meta">Track and resolve support tickets</span>
    </div>
    <div class="content">

        <div class="panel">
            <div class="panel-header"><h2>Create New Ticket</h2></div>
            <div class="panel-body">
                <form action="${pageContext.request.contextPath}/tickets" method="post">
                    <input type="hidden" name="action" value="add" />
                    <div class="form-row">
                        <div class="form-group">
                            <label>Linked Call</label>
                            <select name="callId" required>
                                <option value="">— Select Call —</option>
                                <c:forEach var="call" items="${calls}">
                                    <option value="${call.id}">Call #${call.id} — ${call.customerName} (${call.callTime})</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Subject</label>
                            <input type="text" name="subject" placeholder="Brief summary of the issue" required />
                        </div>
                        <div class="form-group">
                            <label>Description</label>
                            <input type="text" name="description" placeholder="More detail (optional)" />
                        </div>
                        <div class="form-group" style="max-width:140px">
                            <label>Priority</label>
                            <select name="priority">
                                <option value="LOW">Low</option>
                                <option value="MEDIUM" selected>Medium</option>
                                <option value="HIGH">High</option>
                            </select>
                        </div>
                        <div class="form-group" style="max-width:140px; justify-content:flex-end">
                            <label>&nbsp;</label>
                            <button type="submit" class="btn btn-primary">Create Ticket</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>

        <div class="panel">
            <div class="panel-header"><h2>All Tickets</h2></div>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th><th>Customer</th><th>Subject</th><th>Priority</th><th>Status</th><th>Created</th><th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty tickets}">
                                <tr><td colspan="7" class="empty"><p>No tickets yet.</p></td></tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="ticket" items="${tickets}">
                                    <tr>
                                        <td>#${ticket.id}</td>
                                        <td>${ticket.customerName}</td>
                                        <td>${ticket.subject}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${ticket.priority == 'HIGH'}"><span class="badge badge-red">High</span></c:when>
                                                <c:when test="${ticket.priority == 'MEDIUM'}"><span class="badge badge-yellow">Medium</span></c:when>
                                                <c:otherwise><span class="badge badge-gray">Low</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <form action="${pageContext.request.contextPath}/tickets" method="post" style="display:inline;">
                                                <input type="hidden" name="action" value="updateStatus" />
                                                <input type="hidden" name="id" value="${ticket.id}" />
                                                <select name="status" onchange="this.form.submit()" style="font-size:12px; padding:4px 28px 4px 8px;">
                                                    <option value="OPEN" ${ticket.status == 'OPEN' ? 'selected' : ''}>Open</option>
                                                    <option value="IN_PROGRESS" ${ticket.status == 'IN_PROGRESS' ? 'selected' : ''}>In Progress</option>
                                                    <option value="RESOLVED" ${ticket.status == 'RESOLVED' ? 'selected' : ''}>Resolved</option>
                                                    <option value="ESCALATED" ${ticket.status == 'ESCALATED' ? 'selected' : ''}>Escalated</option>
                                                </select>
                                            </form>
                                        </td>
                                        <td>${ticket.createdAt}</td>
                                        <td>
                                            <form action="${pageContext.request.contextPath}/tickets" method="post" style="display:inline;">
                                                <input type="hidden" name="action" value="delete" />
                                                <input type="hidden" name="id" value="${ticket.id}" />
                                                <button type="submit" class="btn btn-danger">Delete</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>

    </div>
</div>
</body>
</html>