<%@ page import="java.math.BigDecimal"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="model.bean.Product" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chi tiết sản phẩm - Thiệp và Hoa</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #993333;
            min-height: 100vh;
            color: #4a4a4a;
            position: relative;
            padding-top: 80px;
            display: flex;
            flex-direction: column;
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

        .layout-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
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
        .nav-links a { text-decoration: none; color: #555; font-weight: 600; transition: 0.3s; position: relative; }
        .nav-links a:hover, .nav-links a.active { color: #ff6b6b; }

        .product-detail-wrapper {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.3);
            margin: 40px auto;
            padding: 40px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 50px;
            max-width: 1100px;
            width: 95%;
        }

        .product-gallery { position: relative; border-radius: 15px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.1); }
        .product-gallery img { width: 100%; height: auto; display: block; object-fit: cover; }

        .discount-badge {
            position: absolute; top: 20px; left: 20px;
            background: #ff6b6b; color: #fff;
            padding: 8px 15px; border-radius: 50px;
            font-weight: 700; font-size: 0.9rem;
            box-shadow: 0 5px 15px rgba(255, 107, 107, 0.4);
        }

        .product-info h1 {
            font-size: 2.2rem; margin-bottom: 15px; color: #333;
        }

        .divider { height: 4px; width: 60px; background: linear-gradient(45deg, #ff6b6b, #4ecdc4); border-radius: 2px; margin-bottom: 20px; }

        .price-wrapper { margin-bottom: 25px; display: flex; align-items: baseline; gap: 15px; }
        .old-price { text-decoration: line-through; color: #999; font-size: 1.1rem; }
        .new-price { color: #ff6b6b; font-size: 2rem; font-weight: 800; }

        .qty-wrapper { margin: 30px 0; display: flex; align-items: center; gap: 15px; }
        .qty-label { font-weight: 600; color: #555; }

        .qty-control { display: flex; align-items: center; border: 1px solid #ddd; border-radius: 50px; overflow: hidden; }
        .qty-btn {
            width: 40px; height: 40px; border: none; background: #f8f9fa;
            cursor: pointer; font-size: 1.2rem; color: #555; transition: 0.2s;
        }
        .qty-btn:hover { background: #ff6b6b; color: white; }
        .qty-input {
            width: 50px; text-align: center; border: none; font-weight: 600; font-size: 1.1rem;
            -moz-appearance: textfield;
        }
        .qty-input::-webkit-outer-spin-button, .qty-input::-webkit-inner-spin-button { -webkit-appearance: none; margin: 0; }

        .add-to-cart-btn {
            width: 100%; padding: 15px; border: none; border-radius: 50px;
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            color: white; font-size: 1.1rem; font-weight: 700;
            cursor: pointer; transition: 0.3s;
            box-shadow: 0 5px 20px rgba(255, 107, 107, 0.3);
            display: flex; align-items: center; justify-content: center; gap: 10px;
        }

        .add-to-cart-btn:hover { transform: translateY(-3px); box-shadow: 0 10px 25px rgba(255, 107, 107, 0.5); }
        .add-to-cart-btn:disabled { background: #ccc; cursor: not-allowed; transform: none; box-shadow: none; }

        .meta-info { margin-top: 20px; font-size: 0.95rem; color: #666; }
        .meta-info b { color: #333; }

        .commit-section { margin-top: 30px; background: #f9f9f9; padding: 20px; border-radius: 12px; }
        .commit-section h3 { font-size: 1.1rem; margin-bottom: 15px; color: #333; }
        .commit-list { list-style: none; }
        .commit-list li { display: flex; align-items: flex-start; margin-bottom: 10px; font-size: 0.95rem; color: #555; }
        .commit-list li i { color: #4ecdc4; margin-right: 10px; margin-top: 4px; }

        footer { background: #2d3436; color: #dfe6e9; padding: 60px 0 30px; margin-top: auto; }
        .footer-content { display: flex; flex-wrap: wrap; gap: 30px; justify-content: space-between; }
        .footer-section { flex: 1; min-width: 200px; }
        .footer-section h3 { margin-bottom: 1.5rem; color: #ff7675; font-size: 1.2rem; text-transform: uppercase; }
        .footer-section ul { list-style: none; }
        .footer-section ul li { margin-bottom: 0.8rem; }
        .footer-section ul li a { color: #b2bec3; text-decoration: none; transition: 0.3s; }
        .footer-section ul li a:hover { color: #ff7675; }
        .footer-bottom { margin-top: 4rem; padding-top: 1.5rem; border-top: 1px solid #636e72; color: #636e72; text-align: center; }

        @media(max-width: 768px) {
            .nav-links { display: none; }
            .product-detail-wrapper { grid-template-columns: 1fr; padding: 20px; margin: 20px auto; }
            .footer-content { flex-direction: column; }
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
    <nav class="layout-container">
        <div class="logo">
            <a href="homepage.jsp" style="text-decoration:none;color:inherit;">
                <i class="fas fa-gift"></i> Thiệp và Hoa
            </a>
        </div>
        <ul class="nav-links">
            <% if(email != null && role == 1){ %>
            <li><a href="admin_dashboard.jsp"><i class="fas fa-cogs"></i> Quản lý</a></li>
            <% } %>
            <li><a href="ProductServlet?action=card"><i class="fas fa-envelope"></i> Thiệp</a></li>
            <li><a href="ProductServlet?action=flower"><i class="fas fa-seedling"></i> Hoa</a></li>
            <% if(email==null){ %>
            <li><a href="login.jsp"><i class="fas fa-sign-in-alt"></i> Đăng nhập</a></li>
            <% } else { %>
            <li><a href="LogoutServlet"><i class="fas fa-sign-out-alt"></i> Đăng xuất (<%= email %>)</a></li>
            <% } %>
            <li><a href="cart.jsp"><i class="fas fa-shopping-cart"></i> Giỏ hàng</a></li>
        </ul>
    </nav>
</header>

<%
    Product product = (Product) request.getAttribute("product");
    if(product == null){
%>
<div style="text-align:center; padding: 150px 20px; color: white;">
    <h2>Sản phẩm không tồn tại hoặc đã bị xóa.</h2>
    <a href="homepage.jsp" style="color: #4ecdc4; margin-top: 10px; display: inline-block;">Quay về trang chủ</a>
</div>
<%
        return;
    }
    BigDecimal oldPrice = product.getPrice().multiply(new BigDecimal("1.2"));

    // Logic active menu đơn giản
    String type = product.getType();
%>

<div class="product-detail-wrapper">
    <div class="product-gallery">
        <% if(product.getImageUrl()!=null && !product.getImageUrl().isEmpty()){ %>
        <img src="<%= product.getImageUrl() %>" alt="<%= product.getName()%>">
        <% } else { %>
        <img src="https://via.placeholder.com/600x600?text=No+Image" alt="no image">
        <% } %>
        <div class="discount-badge">-20%</div>
    </div>

    <div class="product-info">
        <h1><%= product.getName() %></h1>
        <div class="divider"></div>

        <div class="price-wrapper">
            <span class="old-price"><%= String.format("%,.0f₫", oldPrice) %></span>
            <span class="new-price"><%= String.format("%,.0f₫", product.getPrice()) %></span>
        </div>

        <p style="line-height: 1.8; color: #666; margin-bottom: 20px;">
            <%= product.getDescription() %>
        </p>

        <div class="meta-info">
            <p><b>Tình trạng:</b> <span style="color: <%= product.getStock() > 0 ? "#4caf50" : "#f44336" %>"><%= product.getStock() > 0 ? "Còn hàng" : "Hết hàng" %></span></p>
            <p><b>Danh mục:</b> <%= type.equals("flower") ? "Hoa tươi" : "Thiệp chúc mừng" %></p>
            <p><b>Mã SP:</b> #<%= product.getId() %></p>
        </div>

        <form action="<%=request.getContextPath()%>/CartServlet" method="post">
            <input type="hidden" name="action" value="add">
            <input type="hidden" name="productId" value="<%= product.getId() %>">

            <div class="qty-wrapper">
                <span class="qty-label">Số lượng:</span>
                <div class="qty-control">
                    <button type="button" class="qty-btn" onclick="decQty()">-</button>
                    <input type="number" name="quantity" id="qty" value="1" min="1" max="<%= product.getStock() %>" class="qty-input" onchange="validateQty(this)">
                    <button type="button" class="qty-btn" onclick="incQty()">+</button>
                </div>
                <span id="qty-error" style="color:#e74c3c; font-size: 0.9rem; display:none;"><i class="fas fa-exclamation-circle"></i> Quá tồn kho</span>
            </div>

            <button type="submit" class="add-to-cart-btn" id="add-to-cart-btn" <%= product.getStock() <= 0 ? "disabled" : "" %>>
                <i class="fas fa-cart-plus"></i>
                <%= product.getStock() > 0 ? "Thêm Vào Giỏ Hàng" : "Tạm Hết Hàng" %>
            </button>
        </form>

        <div class="commit-section">
            <h3><i class="fas fa-shield-alt"></i> Cam kết chất lượng</h3>
            <ul class="commit-list">
                <li><i class="fas fa-check-circle"></i> Hoa tươi được tuyển chọn kỹ lưỡng mỗi ngày</li>
                <li><i class="fas fa-check-circle"></i> Giao hàng nhanh trong 2h nội thành</li>
                <li><i class="fas fa-check-circle"></i> Tặng kèm thiệp & banner trị giá 20.000đ</li>
                <li><i class="fas fa-check-circle"></i> Hoàn tiền 100% nếu sản phẩm không đúng mẫu</li>
            </ul>
        </div>
    </div>
</div>

<script>
    const maxStock = <%= product.getStock() %>;
    const qtyInput = document.getElementById('qty');
    const qtyError = document.getElementById('qty-error');
    const addToCartBtn = document.getElementById('add-to-cart-btn');

    function validateQty(input) {
        let value = parseInt(input.value);
        if (isNaN(value) || value < 1) value = 1;

        if (value > maxStock) {
            qtyError.style.display = 'inline';
            addToCartBtn.disabled = true;
            addToCartBtn.style.opacity = '0.7';
            return false;
        } else {
            qtyError.style.display = 'none';
            addToCartBtn.disabled = false;
            addToCartBtn.style.opacity = '1';
            return true;
        }
    }

    function incQty() {
        let currentValue = parseInt(qtyInput.value);
        if (currentValue < maxStock) {
            qtyInput.value = currentValue + 1;
            validateQty(qtyInput);
        } else {
            qtyError.style.display = 'inline';
        }
    }

    function decQty() {
        let currentValue = parseInt(qtyInput.value);
        if (currentValue > 1) {
            qtyInput.value = currentValue - 1;
            validateQty(qtyInput);
        }
    }

    document.querySelector('form').addEventListener('submit', function(e) {
        if (!validateQty(qtyInput)) {
            e.preventDefault();
        }
    });

    // Header Scroll Effect
    window.addEventListener('scroll', () => {
        const header = document.querySelector('header');
        if (window.scrollY > 50) {
            header.style.background = 'rgba(255, 255, 255, 0.98)';
            header.style.boxShadow = '0 4px 15px rgba(0, 0, 0, 0.1)';
        } else {
            header.style.background = 'rgba(255, 255, 255, 0.95)';
            header.style.boxShadow = '0 4px 20px rgba(0, 0, 0, 0.1)';
        }
    });
</script>

<footer>
    <div class="layout-container">
        <div class="footer-content">
            <div class="footer-section">
                <h3>Về Chúng Tôi</h3>
                <p style="color: #b2bec3; font-size: 0.95rem; max-width: 250px;">
                    Nơi cảm xúc thăng hoa qua từng cánh hoa và nét bút. Gửi trao yêu thương là sứ mệnh của chúng tôi.
                </p>
            </div>

            <div class="footer-section">
                <h3>Khám Phá</h3>
                <ul>
                    <li><a href="#">Bộ sưu tập Thiệp</a></li>
                    <li><a href="#">Các loại Hoa</a></li>
                    <li><a href="#">Quà tặng kèm</a></li>
                </ul>
            </div>

            <div class="footer-section">
                <h3>Hỗ Trợ</h3>
                <ul>
                    <li><a href="#">Chính sách đổi trả</a></li>
                    <li><a href="#">Theo dõi đơn hàng</a></li>
                    <li><a href="#">Liên hệ tư vấn</a></li>
                </ul>
            </div>

            <div class="footer-section">
                <h3>Kết Nối</h3>
                <div style="display: flex; gap: 15px;">
                    <a href="#" style="color:#b2bec3; font-size:1.5rem"><i class="fab fa-facebook"></i></a>
                    <a href="#" style="color:#b2bec3; font-size:1.5rem"><i class="fab fa-instagram"></i></a>
                    <a href="#" style="color:#b2bec3; font-size:1.5rem"><i class="fab fa-tiktok"></i></a>
                </div>
            </div>
        </div>

        <div class="footer-bottom">
            <p>&copy; 2025 Thiệp và Hoa | Thiết kế bởi Đại học Bách khoa Đà Nẵng</p>
        </div>
    </div>
</footer>
</body>
</html>