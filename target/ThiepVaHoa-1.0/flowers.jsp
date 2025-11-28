<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="model.bean.Product" %>
<%@ page import="model.bo.ProductBo" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thế giới Hoa tươi - Thiệp và Hoa</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        /* --- 1. GLOBAL & BACKGROUND (Đồng bộ Theme) --- */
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

        /* Gạch chân cho menu active */
        .nav-links a.active::after {
            content: ''; position: absolute; bottom: -5px; left: 0; width: 100%; height: 3px;
            background: linear-gradient(45deg, #ff6b6b, #ff8e53); border-radius: 2px;
        }

        /* --- 3. BANNER HOA --- */
        .promo-banner {
            /* Ảnh nền hoa tươi */
            background: linear-gradient(rgba(0,0,0,0.3), rgba(0,0,0,0.3)), url('https://images.unsplash.com/photo-1490750967868-58cb75069ed6?q=80&w=2000&auto=format&fit=crop') center center/cover no-repeat;
            padding: 70px 0;
            margin-top: 70px;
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
            font-size: 3.5rem;
            font-weight: 800;
            text-shadow: 2px 2px 10px rgba(0,0,0,0.5);
            margin-bottom: 10px;
            font-family: 'Segoe UI', serif;
        }

        .promo-desc {
            font-size: 1.2rem;
            background: rgba(255,255,255,0.2);
            display: inline-block;
            padding: 5px 20px;
            border-radius: 50px;
            backdrop-filter: blur(5px);
        }

        /* --- 4. LAYOUT --- */
        .main-content {
            display: flex;
            width: 1150px;
            gap: 30px;
            margin-top: 40px;
            margin-bottom: 50px;
            position: relative;
            z-index: 1;
        }

        /* Sidebar Style */
        .sidebar {
            width: 250px;
            flex-shrink: 0;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 25px;
            border-radius: 15px;
            height: fit-content;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }

        .filter-box h3 {
            margin-bottom: 20px;
            font-size: 1.2rem;
            color: #ff6b6b;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .filter-list { list-style: none; }
        .filter-list li { margin-bottom: 10px; }

        .filter-list a {
            color: #555;
            text-decoration: none;
            padding: 12px 15px;
            display: block;
            background: #f8f9fa;
            border-radius: 10px;
            transition: all 0.3s ease;
            font-weight: 500;
            border: 1px solid transparent;
        }

        .filter-list a:hover, .filter-list a.active {
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            color: white;
            transform: translateX(5px);
            box-shadow: 0 5px 15px rgba(255, 107, 107, 0.3);
            border-color: #ff6b6b;
        }

        /* Products Grid */
        /* Products Grid - ĐÃ CHỈNH SỬA ĐỂ KHÔNG BỊ DỌC */
        .products-container {
            flex: 1; /* Chiếm toàn bộ không gian còn lại */
            width: 100%; /* Bắt buộc mở rộng */
        }

        .products-grid {
            display: grid;
            /* Thay đổi quan trọng: Giảm minmax xuống 200px để dễ dàn hàng ngang hơn */
            /* Hoặc dùng repeat(4, 1fr) nếu muốn cố định 4 cột */
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 25px;
            width: 100%;
        }

        /* Responsive: Trên điện thoại mới cho về hàng dọc */
        @media (max-width: 768px) {
            .products-grid {
                grid-template-columns: repeat(auto-fill, minmax(160px, 1fr)); /* Trên mobile cho nhỏ hơn nữa để được 2 cột */
                gap: 15px;
            }
            .sidebar {
                width: 100%;
                margin-bottom: 20px;
            }
            .main-content {
                flex-direction: column; /* Sidebar lên trên, sản phẩm xuống dưới */
            }
        }

        .product-item {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
            transition: all 0.3s ease;
            position: relative;
            border: 1px solid rgba(255,255,255,0.2);
            text-decoration: none;
            color: inherit;
            display: block;
        }

        .product-item:hover {
            transform: translateY(-10px);
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.4);
        }

        .product-image {
            height: 240px;
            background: #fdfdfd;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        .product-item:hover .product-image img { transform: scale(1.1); }

        .product-image img {
            width: 100%; height: 100%; object-fit: cover;
            transition: transform 0.6s ease;
        }

        .product-image i { font-size: 3rem; color: #eee; }

        .product-info { padding: 20px; text-align: center; }

        .product-title {
            font-size: 1.15rem;
            font-weight: 700;
            margin-bottom: 8px;
            color: #333;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .product-price {
            font-weight: 700;
            color: #ff6b6b;
            font-size: 1.25rem;
            margin-bottom: 15px;
        }

        .btn-view {
            display: inline-block;
            padding: 8px 25px;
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
            box-shadow: 0 4px 10px rgba(78, 205, 196, 0.4);
        }

        /* --- 5. FOOTER --- */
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
            <li><a href="ProductServlet?action=card"><i class="fas fa-envelope"></i> Thiệp</a></li>
            <li><a href="ProductServlet?action=flower" class="active"><i class="fas fa-seedling"></i> Hoa</a></li>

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
                Thế Giới Hoa Tươi
            </div>
            <div class="promo-desc">
                Tươi thắm - Rạng rỡ - Trao gửi yêu thương
            </div>
        </div>
    </div>
</section>

<div class="container">
    <div class="main-content">
        <div class="sidebar">
            <div class="filter-box">
                <h3><i class="fas fa-filter"></i> Phân Loại Hoa</h3>
            </div>
            <ul class="filter-list">
                <li><a href="#" class="active">Tất cả các loại hoa</a></li>
                <li><a href="#">Hoa bó (Bouquet)</a></li>
                <li><a href="#">Hoa giỏ/lẵng</a></li>
                <li><a href="#">Hoa cưới</a></li>
                <li><a href="#">Lan hồ điệp</a></li>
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
                    <h3>Chưa có sản phẩm hoa nào.</h3>
                    <p style="opacity: 0.8">Vui lòng quay lại sau.</p>
                </div>
                <%
                } else {
                    for(Product product : products) {
                        // Chỉ hiển thị nếu cần thiết (tuy nhiên logic lọc thường nằm ở Servlet)
                        // Ở đây ta cứ hiển thị hết list được truyền qua
                %>
                <a href="ProductServlet?action=view&id=<%= product.getId() %>" class="product-item">
                    <div class="product-image">
                        <% if(product.getImageUrl() != null && !product.getImageUrl().isEmpty()) { %>
                        <img src="<%= product.getImageUrl() %>" alt="<%= product.getName() %>">
                        <% } else { %>
                        <i class="fas fa-seedling"></i>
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
                        <span class="btn-view">Mua ngay</span>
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

    // Filter functionality (Demo only)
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