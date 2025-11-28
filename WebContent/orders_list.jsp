<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.bean.Order" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Danh sách đơn hàng - Thiệp và Hoa</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #993333;
            min-height: 100vh;
            color: #4a4a4a;
            position: relative;
            padding: 40px 20px;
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
            max-width: 1100px;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.98);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.3);
            position: relative;
            z-index: 1;
        }

        h1 {
            text-align: center;
            margin-bottom: 2rem;
            font-size: 2rem;
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .table-responsive {
            overflow-x: auto;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.05);
            margin-bottom: 2rem;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            white-space: nowrap;
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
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

        td {
            font-size: 0.95rem;
            color: #555;
        }

        .status-badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .action-btn {
            display: inline-flex;
            justify-content: center;
            align-items: center;
            width: 35px;
            height: 35px;
            border-radius: 50%;
            background: #e3f2fd;
            color: #1976d2;
            text-decoration: none;
            transition: all 0.3s;
        }

        .action-btn:hover {
            background: #1976d2;
            color: white;
            transform: translateY(-2px);
        }

        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 25px;
            background: #636e72;
            color: #fff;
            border-radius: 50px;
            text-decoration: none;
            transition: all 0.3s ease;
            font-weight: 600;
        }

        .btn-back:hover {
            background: #2d3436;
            transform: translateX(-3px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
<div class="container">
    <h1><i class="fas fa-list-alt"></i> Danh Sách Đơn Hàng</h1>

    <div class="table-responsive">
        <table>
            <thead>
            <tr>
                <th>Mã đơn</th>
                <th>Người dùng</th>
                <th>Ngày giao</th>
                <th>Tổng tiền</th>
                <th>Địa chỉ giao</th>
                <th>Trạng thái</th>
                <th>Ngày tạo</th>
                <th>Hành động</th>
            </tr>
            </thead>
            <tbody>
            <%
                List<Order> orders = (List<Order>) request.getAttribute("orders");
                if (orders != null && !orders.isEmpty()) {
                    for (Order o : orders) {
                        String statusColor = "#eee";
                        String statusText = "#333";
                        String status = o.getStatus() != null ? o.getStatus() : "";

                        if(status.equalsIgnoreCase("PENDING")) { statusColor = "#fff3cd"; statusText = "#856404"; }
                        else if(status.equalsIgnoreCase("COMPLETED")) { statusColor = "#d4edda"; statusText = "#155724"; }
                        else if(status.equalsIgnoreCase("CANCELLED")) { statusColor = "#f8d7da"; statusText = "#721c24"; }
            %>
            <tr>
                <td style="font-weight: bold; color: #ff6b6b;">#<%= o.getId() %></td>
                <td><%= o.getUserId() %></td>
                <td><%= o.getDeliveryTime() %></td>
                <td style="font-weight: 600; color: #ff6b6b;"><%= String.format("%,.0f₫", o.getTotalPrice()) %></td>
                <td style="max-width: 200px; overflow: hidden; text-overflow: ellipsis;"><%= o.getDeliveryAddress() %></td>
                <td>
                        <span class="status-badge" style="background-color: <%= statusColor %>; color: <%= statusText %>;">
                            <%= status %>
                        </span>
                </td>
                <td><%= o.getCreateAt() %></td>
                <td>
                    <a class="action-btn" href="OrderItem?action=byOrder&id=<%= o.getId() %>" title="Xem chi tiết">
                        <i class="fas fa-eye"></i>
                    </a>
                </td>
            </tr>
            <%
                }
            } else {
            %>
            <tr><td colspan="8" style="text-align: center; padding: 30px;">Không có đơn hàng nào.</td></tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>

    <a href="admin_dashboard.jsp" class="btn-back">
        <i class="fas fa-arrow-left"></i> Quay lại Dashboard
    </a>
</div>
</body>
</html>