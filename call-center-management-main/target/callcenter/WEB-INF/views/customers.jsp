<p>

       <a href="${pageContext.request.contextPath}/agents">Agents</a> |
       <a href="${pageContext.request.contextPath}/customers">Customers</a> |
       <a href="${pageContext.request.contextPath}/calls">Calls</a> |
       <a href="${pageContext.request.contextPath}/tickets">Tickets</a>
         <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>

</p>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>

<div class="container">
    <h1>Customer Management</h1>

    <h2>Add New Customer</h2>
    <form action="${pageContext.request.contextPath}/customers" method="post" class="agent-form">
        <input type="hidden" name="action" value="add" />
        <input type="text" name="name" placeholder="Customer Name" required />
        <input type="text" name="phone" placeholder="Phone Number" required />
        <input type="email" name="email" placeholder="Email" />
        <button type="submit">Add Customer</button>
    </form>

    <h2>All Customers</h2>
    <table class="agent-table">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Phone</th>
            <th>Email</th>
            <th>Action</th>
        </tr>
        <c:forEach var="customer" items="${customers}">
            <tr>
                <td>${customer.id}</td>
                <td>${customer.name}</td>
                <td>${customer.phone}</td>
                <td>${customer.email}</td>
                <td>
                    <form action="${pageContext.request.contextPath}/customers" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="delete" />
                        <input type="hidden" name="id" value="${customer.id}" />
                        <button type="submit" class="delete-btn">Delete</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </table>

    <p><a href="${pageContext.request.contextPath}/agents">← Back to Agents</a></p>
</div>

</body>
</html>