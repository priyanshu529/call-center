<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.0/chart.umd.min.js"></script>
</head>
<body>

<div class="container">
    <h1>Call Center Dashboard</h1>
    <p>
        <a href="${pageContext.request.contextPath}/agents">Agents</a> |
        <a href="${pageContext.request.contextPath}/customers">Customers</a> |
        <a href="${pageContext.request.contextPath}/calls">Calls</a> |
        <a href="${pageContext.request.contextPath}/tickets">Tickets</a> |
        <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
    </p>

    <div class="summary-cards">
        <div class="card">
            <h3>${totalAgents}</h3>
            <p>Total Agents</p>
        </div>
        <div class="card">
            <h3>${totalCustomers}</h3>
            <p>Total Customers</p>
        </div>
        <div class="card">
            <h3>${totalCalls}</h3>
            <p>Total Calls</p>
        </div>
        <div class="card">
            <h3>${totalTickets}</h3>
            <p>Total Tickets</p>
        </div>
    </div>

    <div class="chart-row">
        <div class="chart-box">
            <h2>Agent Status</h2>
            <canvas id="agentChart"></canvas>
        </div>
        <div class="chart-box">
            <h2>Ticket Status</h2>
            <canvas id="ticketChart"></canvas>
        </div>
    </div>
</div>

<script>
    const agentCtx = document.getElementById('agentChart').getContext('2d');
    new Chart(agentCtx, {
        type: 'pie',
        data: {
            labels: ['Available', 'Busy', 'Offline'],
            datasets: [{
                data: [${availableCount}, ${busyCount}, ${offlineCount}],
                backgroundColor: ['#22c55e', '#f59e0b', '#94a3b8']
            }]
        }
    });

    const ticketCtx = document.getElementById('ticketChart').getContext('2d');
    new Chart(ticketCtx, {
        type: 'pie',
        data: {
            labels: ['Open', 'In Progress', 'Resolved', 'Escalated'],
            datasets: [{
                data: [${openCount}, ${inProgressCount}, ${resolvedCount}, ${escalatedCount}],
                backgroundColor: ['#3b82f6', '#f59e0b', '#22c55e', '#ef4444']
            }]
        }
    });
</script>

</body>
</html>