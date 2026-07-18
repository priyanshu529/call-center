<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard — Call Center</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.0/chart.umd.min.js"></script>
</head>
<body>

<aside class="sidebar">
    <div class="sidebar-logo">
        <span>&#9742; CallCenter</span>
        <small>Management System</small>
    </div>
    <nav>
        <a href="${pageContext.request.contextPath}/dashboard" class="active">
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
        <a href="${pageContext.request.contextPath}/tickets">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/><polyline points="10 9 9 9 8 9"/></svg>
            Tickets
        </a>
    </nav>
    <div class="sidebar-footer">v1.0.0</div>
</aside>

<div class="main">
    <div class="topbar">
        <h1>Dashboard</h1>
        <span class="topbar-meta">Overview of all activity</span>
    </div>
    <div class="content">

        <div class="stats-grid">
            <div class="stat-card">
                <div class="label">Total Agents</div>
                <div class="value accent">${totalAgents}</div>
                <div class="sub">${availableCount} available now</div>
            </div>
            <div class="stat-card">
                <div class="label">Total Customers</div>
                <div class="value accent">${totalCustomers}</div>
                <div class="sub">Registered in system</div>
            </div>
            <div class="stat-card">
                <div class="label">Total Calls</div>
                <div class="value accent">${totalCalls}</div>
                <div class="sub">${answeredCount} answered</div>
            </div>
            <div class="stat-card">
                <div class="label">Total Tickets</div>
                <div class="value accent">${totalTickets}</div>
                <div class="sub">${openCount} open</div>
            </div>
        </div>

        <div class="chart-row">
            <div class="chart-card">
                <h3>Agent Status</h3>
                <canvas id="agentChart"></canvas>
            </div>
            <div class="chart-card">
                <h3>Call Status</h3>
                <canvas id="callChart"></canvas>
            </div>
            <div class="chart-card">
                <h3>Ticket Status</h3>
                <canvas id="ticketChart"></canvas>
            </div>
        </div>

    </div>
</div>

<script>
    Chart.defaults.font.family = 'Inter, system-ui, sans-serif';
    Chart.defaults.font.size = 12;
    const opts = {
        plugins: { legend: { position: 'bottom', labels: { boxWidth: 10, padding: 14 } } },
        cutout: '60%'
    };
    new Chart(document.getElementById('agentChart'), {
        type: 'doughnut',
        data: { labels: ['Available','Busy','Offline'], datasets: [{ data: [${availableCount},${busyCount},${offlineCount}], backgroundColor: ['#22c55e','#f59e0b','#94a3b8'], borderWidth: 0 }] },
        options: opts
    });
    new Chart(document.getElementById('callChart'), {
        type: 'doughnut',
        data: { labels: ['Answered','Missed','Dropped'], datasets: [{ data: [${answeredCount},${missedCount},${droppedCount}], backgroundColor: ['#6366f1','#f59e0b','#ef4444'], borderWidth: 0 }] },
        options: opts
    });
    new Chart(document.getElementById('ticketChart'), {
        type: 'doughnut',
        data: { labels: ['Open','In Progress','Resolved','Escalated'], datasets: [{ data: [${openCount},${inProgressCount},${resolvedCount},${escalatedCount}], backgroundColor: ['#3b82f6','#f59e0b','#22c55e','#ef4444'], borderWidth: 0 }] },
        options: opts
    });
</script>
</body>
</html>