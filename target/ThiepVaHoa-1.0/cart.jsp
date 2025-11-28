<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.bean.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.math.BigDecimal" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giỏ hàng - Thiệp và Hoa</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        /* --- 1. GLOBAL & BACKGROUND --- */
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #993333; /* Màu đỏ mận */
            min-height: 100vh;
            padding-top: 80px; /* Chừa chỗ cho header fixed */
            color: #4a4a4a;
            position: relative;
        }

        /* Lớp phủ Grain */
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
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* --- 2. HEADER/NAVBAR --- */
        header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            transition: all 0.3s ease;
        }

        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 0;
        }

        .logo {
            font-size: 1.8rem;
            font-weight: 800;
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .nav-links { display: flex; list-style: none; gap: 2rem; }

        .nav-links a {
            text-decoration: none;
            color: #555;
            font-weight: 600;
            transition: all 0.3s ease;
            position: relative;
        }

        .nav-links a:hover, .nav-links a.active { color: #ff6b6b; }

        .nav-links a.active::after {
            content: ''; position: absolute; bottom: -5px; left: 0; width: 100%; height: 3px;
            background: linear-gradient(45deg, #ff6b6b, #ff8e53); border-radius: 2px;
        }

        /* --- 3. CART CONTAINER --- */
        .cart-container {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.3);
            margin: 2rem 0;
            overflow: hidden;
            position: relative;
            z-index: 1;
        }

        .cart-header {
            /* Gradient Cam/Hồng chủ đạo */
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            color: white;
            padding: 2rem;
            text-align: center;
        }

        .cart-header h1 { margin: 0; font-size: 2rem; }
        .cart-header p { margin-top: 5px; opacity: 0.9; }

        .cart-content { padding: 2rem; }

        /* --- 4. CART ITEMS --- */
        .cart-item {
            display: flex;
            align-items: center;
            gap: 1.5rem;
            padding: 1.5rem;
            border-bottom: 1px solid #eee;
            background: #fff;
            transition: all 0.3s ease;
            position: relative;
            border-radius: 10px;
            margin-bottom: 10px;
            border: 1px solid #f0f0f0;
        }

        .cart-item:hover {
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transform: translateY(-2px);
            border-color: #ffccbc;
        }

        .item-image {
            flex: 0 0 100px;
            height: 100px;
            background: #f8f9fa;
            border-radius: 10px;
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid #eee;
        }

        .item-image img { width: 100%; height: 100%; object-fit: cover; }
        .item-image i { font-size: 2rem; color: #ddd; }

        .item-details { flex: 1; min-width: 0; }
        .item-details h3 { font-size: 1.2rem; color: #333; margin-bottom: 5px; }
        .item-details p { color: #888; font-size: 0.9rem; }

        .item-price {
            font-weight: 700;
            color: #ff6b6b; /* Màu giá tiền */
            font-size: 1.2rem;
            min-width: 120px;
            text-align: right;
        }

        /* Quantity Input */
        .quantity-controls input {
            width: 60px;
            padding: 8px;
            text-align: center;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-weight: 600;
            color: #333;
        }
        .quantity-controls input:focus {
            border-color: #4ecdc4;
            outline: none;
        }

        /* Remove Button */
        .remove-wrapper {
            position: relative;
            margin-left: 20px;
        }
        .remove-btn {
            background: #ffebee;
            color: #e74c3c;
            border: none;
            width: 35px;
            height: 35px;
            border-radius: 50%;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: 0.3s;
        }
        .remove-btn:hover { background: #e74c3c; color: white; transform: rotate(90deg); }

        /* --- 5. SUMMARY & ACTIONS --- */
        .cart-summary {
            background: #fafafa;
            padding: 2rem;
            border-radius: 15px;
            margin-top: 2rem;
            border: 1px dashed #ddd;
        }

        .summary-row {
            display: flex; justify-content: space-between; margin-bottom: 1rem; font-size: 1.1rem;
        }
        .summary-row.total {
            font-size: 1.5rem; font-weight: 800; color: #ff6b6b;
            border-top: 2px solid #eee; padding-top: 1rem; margin-top: 1rem;
        }

        .cart-actions {
            display: flex; gap: 1rem; margin-top: 2rem; flex-wrap: wrap; justify-content: flex-end;
        }

        .btn {
            padding: 12px 25px;
            border: none;
            border-radius: 50px;
            font-size: 1rem;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        /* Nút Thanh Toán (Primary) */
        .btn-primary {
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            color: white;
            box-shadow: 0 4px 15px rgba(255, 107, 107, 0.4);
        }
        .btn-primary:hover { transform: translateY(-3px); box-shadow: 0 6px 20px rgba(255, 107, 107, 0.6); }

        /* Nút Tiếp tục (Secondary) */
        .btn-secondary { background: #fff; border: 2px solid #eee; color: #555; }
        .btn-secondary:hover { border-color: #4ecdc4; color: #4ecdc4; background: #fff; }

        /* Nút Xóa (Danger) */
        .btn-danger { background: #ffebee; color: #c62828; }
        .btn-danger:hover { background: #c62828; color: white; }

        /* Empty Cart */
        .empty-cart { text-align: center; padding: 4rem 2rem; }
        .empty-cart i { font-size: 5rem; color: #eee; margin-bottom: 1.5rem; }
        .empty-cart h2 { color: #333; margin-bottom: 1rem; }

        /* Modal */
        .modal {
            position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0,0,0,0.7);
            display: none; justify-content: center; align-items: center; z-index: 2000;
            backdrop-filter: blur(5px);
        }
        .modal-content {
            width: 95%; max-width: 900px; height: 85%;
            background: #fff; border-radius: 15px; position: relative; overflow: hidden;
            box-shadow: 0 25px 50px rgba(0,0,0,0.5);
        }
        .close-btn {
            position: absolute; top: 15px; right: 20px; font-size: 28px;
            color: #555; cursor: pointer; z-index: 10; transition: 0.2s;
        }
        .close-btn:hover { color: #ff6b6b; }

        @media (max-width: 768px) {
            .cart-item { flex-direction: column; align-items: flex-start; }
            .item-image { width: 100%; height: 200px; }
            .item-price { text-align: left; margin: 10px 0; }
            .remove-wrapper { position: absolute; top: 15px; right: 15px; margin: 0; }
            .cart-actions { flex-direction: column; }
            .btn { width: 100%; justify-content: center; }
        }
    </style>
</head>

<body>
<%
    String email = (String) session.getAttribute("email");
    Object roleObj = session.getAttribute("role");
    int role = (roleObj != null) ? (int) roleObj : 0;
%>

<header>
    <nav class="container">
        <div class="logo">
            <a href="homepage.jsp" style="text-decoration: none; color: inherit;">
                <i class="fas fa-gift"></i> Thiệp và Hoa
            </a>
        </div>
        <ul class="nav-links">
            <li><a href="ProductServlet?action=card"><i class="fas fa-envelope"></i> Thiệp</a></li>
            <li><a href="ProductServlet?action=flower"><i class="fas fa-seedling"></i> Hoa</a></li>
            <% if(email==null){ %>
            <li><a href="login.jsp"><i class="fas fa-sign-in-alt"></i> Đăng nhập</a></li>
            <% } else { %>
            <li><a href="LogoutServlet"><i class="fas fa-sign-out-alt"></i> Đăng xuất (<%= email %>)</a></li>
            <% } %>
            <li><a href="cart.jsp" class="active"><i class="fas fa-shopping-cart"></i> Giỏ hàng</a></li>
        </ul>
    </nav>
</header>

<div class="container">
    <div class="cart-container">
        <div class="cart-header">
            <h1><i class="fas fa-shopping-bag"></i> Giỏ Hàng Của Bạn</h1>
            <p>Kiểm tra lại sản phẩm trước khi thanh toán</p>
        </div>

        <div class="cart-content">
            <%
                Cart cart = (Cart) session.getAttribute("cart");
                if (cart == null || cart.isEmpty()) {
            %>
            <div class="empty-cart">
                <i class="fas fa-shopping-cart"></i>
                <h2>Giỏ hàng của bạn đang trống</h2>
                <p style="color: #888;">Hãy thêm những món quà ý nghĩa vào đây nhé!</p>
                <a href="homepage.jsp" class="btn btn-primary" style="margin-top: 20px;">
                    <i class="fas fa-arrow-left"></i> Quay lại mua sắm
                </a>
            </div>
            <%
            } else {
            %>
            <div class="cart-items">
                <% for (CartItem item : cart.getItems()) { Product p = item.getProduct(); %>
                <div class="cart-item">
                    <div class="item-image">
                        <% if (p.getImageUrl() != null && !p.getImageUrl().isEmpty()) { %>
                        <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>" >
                        <% } else if ("flower".equals(p.getType())) { %>
                        <i class="fas fa-seedling"></i>
                        <% } else { %>
                        <i class="far fa-envelope"></i>
                        <% } %>
                    </div>

                    <div class="item-details">
                        <h3><%= p.getName() %></h3>
                        <p><%= p.getDescription() %></p>
                    </div>

                    <div class="quantity-controls">
                        <input type="number"
                               data-id="<%= p.getId() %>"
                               value="<%= item.getQuantity() %>"
                               min="1"
                               onchange="updateQuantity('<%= p.getId() %>', this.value, true)">
                    </div>

                    <div class="item-price">
                        <%= (p.getPrice().intValue() == 0) ? "Miễn phí" : String.format("%,.0f₫", p.getPrice()) %>
                    </div>

                    <div class="remove-wrapper">
                        <button class="remove-btn" onclick="removeItem('<%= p.getId() %>')" title="Xóa sản phẩm">
                            <i class="fas fa-times"></i>
                        </button>
                    </div>
                </div>
                <% } %>
            </div>

            <div class="cart-summary">
                <div class="summary-row">
                    <span>Tổng số sản phẩm:</span>
                    <span style="font-weight: 600;"><%= cart.getTotalItems() %></span>
                </div>
                <div class="summary-row total">
                    <span>Thành tiền:</span>
                    <span><%= cart.getFormattedTotalPrice() %></span>
                </div>
            </div>

            <div class="cart-actions">
                <button class="btn btn-danger" onclick="clearCart()" style="margin-right: auto;">
                    <i class="fas fa-trash-alt"></i> Xóa tất cả
                </button>

                <a href="homepage.jsp" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i> Mua thêm
                </a>

                <% if (email != null && !email.isEmpty()) { %>
                <a href="javascript:void(0)" onclick="checkout()" class="btn btn-primary">
                    Thanh toán ngay <i class="fas fa-arrow-right"></i>
                </a>
                <% } else {
                    String redirectUrl = request.getRequestURI() + (request.getQueryString() != null ? "?" + request.getQueryString() : "");
                %>
                <button class="btn btn-primary" onclick="window.location.href='login.jsp?redirect=' + encodeURIComponent('<%= redirectUrl %>')">
                    <i class="fas fa-user-lock"></i> Đăng nhập để thanh toán
                </button>
                <% } %>
            </div>
            <% } %>
        </div>
    </div>
</div>

<script>
    function clearCart() {
        if (confirm('Bạn có chắc muốn xóa toàn bộ giỏ hàng không?')) {
            postToCartServlet('clear');
        }
    }

    function removeItem(productId) {
        if (confirm("Xóa sản phẩm này khỏi giỏ hàng?")) {
            postToCartServlet('remove', productId);
        }
    }

    function updateQuantity(productId, value) {
        let quantity = parseInt(value);
        if (isNaN(quantity) || quantity < 1) quantity = 1;

        // Sử dụng GET để update (hoặc POST tùy servlet của bạn)
        window.location.href = `CartServlet?action=update&productId=${productId}&quantity=${quantity}`;
    }

    // Helper function để gửi POST request
    function postToCartServlet(action, productId = null) {
        const form = document.createElement('form');
        form.method = 'POST';
        form.action = 'CartServlet';

        const actionInput = document.createElement('input');
        actionInput.type = 'hidden';
        actionInput.name = 'action';
        actionInput.value = action;
        form.appendChild(actionInput);

        if (productId) {
            const idInput = document.createElement('input');
            idInput.type = 'hidden';
            idInput.name = 'productId';
            idInput.value = productId;
            form.appendChild(idInput);
        }

        document.body.appendChild(form);
        form.submit();
    }

    /* --- Modal Logic --- */
    function checkout() {
        document.getElementById('checkoutModal').style.display = 'flex';
        document.getElementById('checkoutFrame').src = 'checkout.jsp';
    }

    function closeCheckout() {
        document.getElementById('checkoutModal').style.display = 'none';
        // Reload lại trang để cập nhật nếu checkout thành công (tuỳ chọn)
        // window.location.reload();
    }

    // Đóng modal khi click ra ngoài
    window.onclick = function(event) {
        let modal = document.getElementById('checkoutModal');
        if (event.target == modal) {
            closeCheckout();
        }
    }
</script>

<div id="checkoutModal" class="modal">
    <div class="modal-content">
        <span class="close-btn" onclick="closeCheckout()">&times;</span>
        <iframe id="checkoutFrame" style="width:100%;height:100%;border:none;"></iframe>
    </div>
</div>

</body>
</html>