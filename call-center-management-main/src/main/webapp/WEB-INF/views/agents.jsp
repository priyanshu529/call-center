<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Agents — Call Center</title>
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
        <a href="${pageContext.request.contextPath}/agents" class="active">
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
        <a href="${pageContext.request.contextPath}/tickets">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/><polyline points="10 9 9 9 8 9"/></svg>
            Tickets
        </a>
    </nav>
    <div class="sidebar-footer">v1.0.0</div>
</aside>

<div class="main">
    <div class="topbar">
        <h1>Agents</h1>
        <span class="topbar-meta">Manage your support team</span>
    </div>
    <div class="content">

        <div class="panel">
            <div class="panel-header"><h2>Add New Agent</h2></div>
            <div class="panel-body">
                <form action="${pageContext.request.contextPath}/agents" method="post">
                    <input type="hidden" name="action" value="add" />
                    <div class="form-row">
                        <div class="form-group">
                            <label>Full Name</label>
                            <input type="text" name="name" placeholder="e.g. Jane Smith" required />
                        </div>
                        <div class="form-group">
                            <label>Email</label>
                            <input type="email" name="email" placeholder="jane@example.com" required />
                        </div>
                        <div class="form-group">
                            <label>Department</label>
                            <input type="text" name="department" placeholder="e.g. Support" />
                        </div>
                        <div class="form-group" style="max-width:160px">
                            <label>Status</label>
                            <select name="status">
                                <option value="AVAILABLE">Available</option>
                                <option value="BUSY">Busy</option>
                                <option value="OFFLINE">Offline</option>
                            </select>
                        </div>
                        <div class="form-group" style="max-width:120px; justify-content:flex-end">
                            <label>&nbsp;</label>
                            <button type="submit" class="btn btn-primary">Add Agent</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>

        <div class="panel">
            <div class="panel-header"><h2>All Agents</h2></div>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th><th>Name</th><th>Email</th><th>Department</th><th>Status</th><th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty agents}">
                                <tr><td colspan="6" class="empty"><p>No agents yet. Add one above.</p></td></tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="agent" items="${agents}">
                                    <tr>
                                        <td>#${agent.id}</td>
                                        <td>${agent.name}</td>
                                        <td>${agent.email}</td>
                                        <td>${agent.department}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${agent.status == 'AVAILABLE'}"><span class="badge badge-green">Available</span></c:when>
                                                <c:when test="${agent.status == 'BUSY'}"><span class="badge badge-yellow">Busy</span></c:when>
                                                <c:otherwise><span class="badge badge-gray">Offline</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <form action="${pageContext.request.contextPath}/agents" method="post" style="display:inline;">
                                                <input type="hidden" name="action" value="delete" />
                                                <input type="hidden" name="id" value="${agent.id}" />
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