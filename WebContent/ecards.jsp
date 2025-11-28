<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="model.bean.Product" %>
<%@ page import="model.bo.ProductBo" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sản phẩm - Thiệp và Hoa</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        /* --- 1. GLOBAL & BACKGROUND --- */
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #993333; /* Màu đỏ mận chủ đạo */
            min-height: 100vh;
            color: #4a4a4a;
            position: relative;
            display: flex;
            flex-direction: column;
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

        /* --- 2. HEADER --- */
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

        /* --- 3. BANNER --- */
        .promo-banner {
            background: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('https://images.unsplash.com/photo-1513201099705-a9746e1e201f?q=80&w=1000&auto=format&fit=crop') center center/cover no-repeat;
            padding: 60px 0;
            margin-top: 70px; /* Bù header */
            position: relative;
            border-bottom: 5px solid rgba(255,255,255,0.1);
        }

        .promo-content {
            text-align: center;
            color: white;
            z-index: 1;
            position: relative;
        }

        .free-text {
            font-size: 3rem;
            font-weight: 800;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
            margin-bottom: 10px;
        }

        /* --- 4. LAYOUT: SIDEBAR & GRID --- */
        .main-content {
            display: flex;
            gap: 30px;
            margin-top: 40px;
            margin-bottom: 50px;
            position: relative;
            left: -30%;
            z-index: 1;
        }

        /* Sidebar */
        .sidebar {
            width: 250px;
            flex-shrink: 0;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 20px;
            border-radius: 15px;
            height: fit-content;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }

        .filter-box h3 {
            margin-bottom: 15px;
            font-size: 1.2rem;
            color: #ff6b6b;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
        }

        .filter-list { list-style: none; }
        .filter-list li { margin-bottom: 8px; }

        .filter-list a {
            color: #555;
            text-decoration: none;
            padding: 10px 15px;
            display: block;
            background: #f8f9fa;
            border-radius: 8px;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .filter-list a:hover, .filter-list a.active {
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            color: white;
            transform: translateX(5px);
            box-shadow: 0 4px 10px rgba(255, 107, 107, 0.3);
        }

        /* Products Grid */
        .products-container { flex: 1; }

        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
            gap: 25px;
        }

        .product-item {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
            transition: all 0.3s ease;
            position: relative;
            border: 1px solid rgba(255,255,255,0.2);
        }

        .product-item:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
        }

        .product-image {
            height: 220px;
            background: #f1f2f6;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        /* Hiệu ứng zoom ảnh */
        .product-item:hover .product-image img { transform: scale(1.1); }

        .product-image img {
            width: 100%; height: 100%; object-fit: cover;
            transition: transform 0.5s ease;
        }

        .product-image i { font-size: 3rem; color: #ddd; }

        .product-info { padding: 20px; text-align: center; }

        .product-title {
            font-size: 1.1rem;
            font-weight: 700;
            margin-bottom: 10px;
            color: #333;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .product-price {
            font-weight: 700;
            color: #ff6b6b;
            font-size: 1.2rem;
            margin-bottom: 15px;
        }

        .btn-view {
            display: inline-block;
            padding: 8px 20px;
            border-radius: 50px;
            background: #fff;
            border: 1px solid #4ecdc4;
            color: #4ecdc4;
            font-size: 0.9rem;
            font-weight: 600;
            transition: 0.3s;
        }

        .product-item:hover .btn-view {
            background: linear-gradient(45deg, #4ecdc4, #556270);
            color: white;
            border-color: transparent;
        }

        /* --- 5. FOOTER (ĐỒNG BỘ) --- */
        footer {
            background: #2d3436;
            color: #dfe6e9;
            padding: 60px 0 30px;
            margin-top: auto;
        }

        .footer-content {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            flex-wrap: wrap;
            gap: 30px;
        }

        .footer-section { flex: 1; min-width: 200px; }

        .footer-section h3 {
            margin-bottom: 1.5rem;
            color: #ff7675;
            font-size: 1.2rem;
            text-transform: uppercase;
            position: relative;
        }

        .footer-section h3::after {
            content: ''; position: absolute; left: 0; bottom: -5px;
            width: 30px; height: 2px; background: #ff7675;
        }

        .footer-section ul { list-style: none; }
        .footer-section ul li { margin-bottom: 0.8rem; }
        .footer-section ul li a { color: #b2bec3; text-decoration: none; transition: 0.3s; }
        .footer-section ul li a:hover { color: #ff7675; padding-left: 5px; }

        .footer-bottom {
            margin-top: 4rem; padding-top: 1.5rem; border-top: 1px solid #636e72;
            color: #636e72; text-align: center;
        }

        @media (max-width: 768px) {
            .nav-links { display: none; }
            .main-content { flex-direction: column; }
            .sidebar { width: 100%; }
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
    <nav class="container">
        <div class="logo">
            <a href="homepage.jsp" style="text-decoration: none; color: inherit;">
                <i class="fas fa-gift"></i> Thiệp và Hoa
            </a>
        </div>
        <ul class="nav-links">
            <%
                // Xác định trang hiện tại để active menu
                String currentAction = request.getParameter("action");
                if(currentAction == null) currentAction = "";
            %>
            <li><a href="ProductServlet?action=card" class="<%= "card".equals(currentAction) ? "active" : "" %>"><i class="fas fa-envelope"></i> Thiệp</a></li>
            <li><a href="ProductServlet?action=flower" class="<%= "flower".equals(currentAction) ? "active" : "" %>"><i class="fas fa-seedling"></i> Hoa</a></li>

            <% if(email==null){ %>
            <li><a href="login.jsp"><i class="fas fa-sign-in-alt"></i> Đăng nhập</a></li>
            <% } else { %>
            <li><a href="LogoutServlet"><i class="fas fa-sign-out-alt"></i> Đăng xuất</a></li>
            <% } %>
            <li><a href="cart.jsp"><i class="fas fa-shopping-cart"></i> Giỏ hàng</a></li>
        </ul>
    </nav>
</header>

<section class="promo-banner">
    <div class="container">
        <div class="promo-content">
            <div class="free-text">
                <% if("flower".equals(currentAction)) { %>
                Thế Giới Hoa Tươi
                <% } else { %>
                Bộ Sưu Tập Thiệp
                <% } %>
            </div>
            <p style="font-size: 1.2rem; opacity: 0.9;">Trao gửi yêu thương qua từng món quà ý nghĩa</p>
        </div>
    </div>
</section>

<div class="container">
    <div class="main-content">
        <div class="sidebar">
            <div class="filter-box">
                <h3><i class="fas fa-filter"></i> Danh Mục</h3>
            </div>
            <ul class="filter-list">
                <li><a href="#" class="active">Tất cả sản phẩm</a></li>
                <li><a href="#">Sản phẩm mới</a></li>
                <li><a href="#">Bán chạy nhất</a></li>
                <li><a href="#">Khuyến mãi</a></li>
            </ul>
        </div>

        <div class="products-container">
            <div class="products-grid">
                <%
                    List<Product> products = (List<Product>) request.getAttribute("products");
                    if(products == null) products = new ArrayList<>();

                    if(products.isEmpty()) {
                %>
                <div style="grid-column: 1/-1; text-align: center; color: white; padding: 50px;">
                    <h3>Chưa có sản phẩm nào trong danh mục này.</h3>
                </div>
                <%
                } else {
                    for(Product product : products) {
                %>
                <a href="ProductServlet?action=view&id=<%= product.getId() %>" style="text-decoration: none; color: inherit;">
                    <div class="product-item">
                        <div class="product-image">
                            <% if(product.getImageUrl() != null && !product.getImageUrl().isEmpty()) { %>
                            <img src="<%= product.getImageUrl() %>" alt="<%= product.getName() %>">
                            <% } else { %>
                            <% if("flower".equals(product.getType())) { %>
                            <i class="fas fa-seedling"></i>
                            <% } else { %>
                            <i class="far fa-envelope"></i>
                            <% } %>
                            <% } %>
                        </div>
                        <div class="product-info">
                            <div class="product-title"><%= product.getName() %></div>
                            <div class="product-price">
                                <% if(product.getPrice().intValue() == 0) { %>
                                Liên hệ
                                <% } else { %>
                                <%= String.format("%,.0f₫", product.getPrice()) %>
                                <% } %>
                            </div>
                            <span class="btn-view">Xem chi tiết</span>
                        </div>
                    </div>
                </a>
                <%      }
                }
                %>
            </div>
        </div>
    </div>
</div>

<footer>
    <div class="container">
        <div class="footer-content">
            <div class="footer-section">
                <h3>Về Chúng Tôi</h3>
                <p style="color: #b2bec3; font-size: 0.95rem;">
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

<script>
    // Header scroll effect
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

    // Filter functionality
    document.querySelectorAll('.filter-list a').forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            document.querySelectorAll('.filter-list a').forEach(l => l.classList.remove('active'));
            this.classList.add('active');
        });
    });
</script>
</body>
</html>