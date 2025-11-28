<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="model.bean.Order" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.util.Map" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thống kê doanh thu</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #993333;
            min-height: 100vh;
            color: #000;
            position: relative;
        }

        body::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><pattern id="grain" width="100" height="100" patternUnits="userSpaceOnUse"><circle cx="25" cy="25" r="1" fill="white" opacity="0.1"/><circle cx="75" cy="75" r="1" fill="white" opacity="0.1"/><circle cx="50" cy="10" r="0.5" fill="white" opacity="0.1"/><circle cx="10" cy="60" r="0.5" fill="white" opacity="0.1"/><circle cx="90" cy="40" r="0.5" fill="white" opacity="0.1"/></pattern></defs><rect width="100" height="100" fill="url(%23grain)"/></svg>');
            pointer-events: none;
            z-index: -1;
            background-attachment: fixed;
        }

        .container {
            max-width: 1000px;
            margin: 40px auto;
            padding: 30px;
            background: rgba(255, 255, 255, 0.98);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.3);
            position: relative;
            z-index: 1;
        }

        h1 {
            text-align: center;
            margin-bottom: 1rem;
            font-size: 2rem;
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        h3 {
            text-align: center;
            margin-bottom: 2rem;
            color: #000;
            font-size: 1.5rem;
            font-weight: 600;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 2rem;
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 0 20px rgba(0,0,0,0.05);
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
            color: #000;
        }

        th {
            background: #e74c3c;
            color: #fff;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.9rem;
        }

        tr:hover {
            background-color: #fff5f5;
        }

        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-top: 2rem;
            padding: 10px 20px;
            background: #636e72;
            color: #fff;
            border-radius: 50px;
            text-decoration: none;
            transition: all 0.3s ease;
            font-weight: 600;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .back-btn:hover {
            background: #2d3436;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
<%
    Map<String, BigDecimal> monthlyRevenue = (Map<String, BigDecimal>) request.getAttribute("monthlyRevenue");
    BigDecimal totalPaid = (BigDecimal) request.getAttribute("totalPaid");
    if(monthlyRevenue == null) monthlyRevenue = new HashMap<>();
    if(totalPaid == null) totalPaid = BigDecimal.ZERO;
%>
<div class="container">
    <h1>Thống Kê Doanh Thu</h1>
    <h3>Tổng doanh thu: <%= String.format("%,.0f₫", totalPaid) %></h3>

    <canvas id="revChart" height="120"></canvas>

    <table>
        <thead>
        <tr>
            <th>Tháng</th>
            <th>Doanh thu</th>
        </tr>
        </thead>
        <tbody>
        <% for(Map.Entry<String, BigDecimal> entry: monthlyRevenue.entrySet()){ %>
        <tr>
            <td><%= entry.getKey() %></td>
            <td><%= String.format("%,.0f₫", entry.getValue()) %></td>
        </tr>
        <% } %>
        <% if(monthlyRevenue.isEmpty()) { %>
        <tr><td colspan="2" style="text-align:center">Chưa có dữ liệu</td></tr>
        <% } %>
        </tbody>
    </table>

    <a href="admin_dashboard.jsp" class="back-btn">
        <i class="fas fa-arrow-left"></i> Quay lại
    </a>
</div>

<script>
    const ctx = document.getElementById('revChart');
    const labels = [<% for(String key : monthlyRevenue.keySet()) { %>"<%= key %>", <% } %>];
    const data = [<% for(BigDecimal val : monthlyRevenue.values()) { %><%= val %>, <% } %>];

    new Chart(document.getElementById('revChart'), {
        type: 'bar',
        data: {
            labels: labels,
            datasets: [{
                label: 'Doanh thu (VNĐ)',
                data: data,
                backgroundColor: '#4ecdc4',
                borderColor: '#4ecdc4',
                borderWidth: 1,
                borderRadius: 5
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { display: false }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    grid: {
                        color: '#f0f0f0'
                    },
                    ticks: { color: '#000' }
                },
                x: {
                    grid: {
                        display: false
                    },
                    ticks: { color: '#000' }
                }
            }
        }
    });
</script>
</body>
</html>