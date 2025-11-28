<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="model.bean.Product" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thiệp và Hoa - Gửi trao yêu thương</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            color: #4a4a4a;
            background: #993333;
            min-height: 100vh;
            display: flex;
            flex-direction: column; /* Giúp footer luôn nằm dưới cùng */
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* Header */
        header {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(15px);
            box-shadow: 0 4px 20px rgba(255, 107, 107, 0.1);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            transition: all 0.3s ease;
            border-bottom: 1px solid rgba(255,255,255,0.5);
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
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .nav-links {
            display: flex;
            list-style: none;
            gap: 2rem;
        }

        .nav-links a {
            text-decoration: none;
            color: #555;
            font-weight: 600;
            transition: all 0.3s ease;
            position: relative;
            font-size: 0.95rem;
        }

        .nav-links a:hover {
            color: #ff6b6b;
        }

        .nav-links a::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0;
            height: 3px;
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            border-radius: 2px;
            transition: width 0.3s ease;
        }

        .nav-links a:hover::after {
            width: 100%;
        }

        /* Hero Section */
        .hero {
            height: 70vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
            position: relative;
            overflow: hidden;
            margin-bottom: 2rem;
            margin-top: 60px; /* Bù trừ cho header fixed */
        }

        .hero::before {
            content: "";
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            width: 100%;
            height: 100%;
            background: url('https://images.unsplash.com/photo-1490750967868-58cb75069ed6?q=80&w=2000&auto=format&fit=crop') center center/cover no-repeat;
            filter: brightness(0.6) contrast(1.1);
            z-index: 0;
        }

        .hero-content {
            z-index: 1;
            position: relative;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(5px);
            padding: 3rem;
            border-radius: 30px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
        }

        .hero h1 {
            font-size: 3.5rem;
            margin-bottom: 1rem;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
            font-family: 'Segoe UI', serif;
        }

        .hero p {
            font-size: 1.3rem;
            margin-bottom: 2rem;
            font-weight: 300;
        }

        /* Buttons */
        .cta-buttons {
            display: flex;
            gap: 1.5rem;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            padding: 12px 35px;
            border: none;
            border-radius: 50px;
            font-size: 1rem;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.8rem;
            transition: all 0.3s ease;
            cursor: pointer;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .btn-primary {
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            color: white;
        }
        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(255, 107, 107, 0.4);
        }

        .btn-secondary {
            background: linear-gradient(45deg, #4ecdc4, #556270);
            color: white;
        }
        .btn-secondary:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(78, 205, 196, 0.4);
        }

        /* Features Section */
        .features {
            padding: 4rem 0;
            background: transparent;
        }

        .section-title {
            text-align: center;
            font-size: 2.5rem;
            margin-bottom: 3rem;
            background: white;
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            font-weight: 800;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2.5rem;
        }

        .feature-card {
            background: #ffffff;
            padding: 2.5rem;
            border-radius: 25px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(255, 107, 107, 0.08);
            transition: all 0.4s ease;
            border: 1px solid rgba(255,255,255,0.5);
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(255, 107, 107, 0.15);
        }

        .feature-icon {
            font-size: 3.5rem;
            margin-bottom: 1.5rem;
            background: linear-gradient(45deg, #ff9a9e, #fad0c4);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .feature-card h3 {
            color: #333;
            margin-bottom: 1rem;
            font-size: 1.4rem;
        }

        /* Products Section */
        .products {
            padding: 2rem 0 6rem 0;
            background: #884949;
            border-radius: 50px 50px 0 0;
            box-shadow: 0 -10px 30px rgba(0,0,0,0.03);
            flex: 1; /* Đẩy footer xuống dưới */
        }

        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 2.5rem;
            margin-top: 2rem;
        }

        .product-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            border: 1px solid #f0f0f0;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
        }

        .product-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
        }

        .product-image {
            height: 280px;
            background: #f8f9fa;
            position: relative;
            overflow: hidden;
        }

        .product-card:hover .product-image img {
            transform: scale(1.1);
        }

        .product-image img {
            transition: transform 0.5s ease;
        }

        .product-content {
            padding: 1.5rem;
            text-align: center;
        }

        .product-card h3 {
            font-size: 1.3rem;
            margin-bottom: 0.5rem;
            color: #444;
        }

        .product-card p {
            color: #888;
            font-size: 0.9rem;
            margin-bottom: 1rem;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .product-price {
            font-size: 1.4rem;
            font-weight: 700;
            color: #ff6b6b;
            margin-bottom: 1.2rem;
            font-family: monospace;
        }

        /* --- FOOTER ĐƯỢC CHỈNH SỬA THEO HÀNG NGANG --- */
        footer {
            background: #2d3436;
            color: #dfe6e9;
            padding: 60px 0 30px;
            margin-top: auto; /* Đảm bảo footer luôn ở đáy */
        }

        .footer-content {
            /* Dùng Flexbox thay vì Grid để dễ dàn hàng ngang */
            display: flex;
            justify-content: space-between; /* Căn đều khoảng cách giữa các cột */
            align-items: flex-start; /* Căn đầu trên */
            flex-wrap: wrap; /* Cho phép xuống dòng trên màn hình nhỏ */
            gap: 30px; /* Khoảng cách giữa các cột */
        }

        .footer-section {
            flex: 1; /* Mỗi cột chiếm 1 phần bằng nhau */
            min-width: 200px; /* Chiều rộng tối thiểu để không bị bóp nghẹt */
        }

        .footer-section h3 {
            margin-bottom: 1.5rem;
            color: #ff7675;
            font-size: 1.2rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            position: relative;
        }

        /* Gạch chân nhỏ dưới tiêu đề footer cho đẹp */
        .footer-section h3::after {
            content: '';
            position: absolute;
            left: 0;
            bottom: -5px;
            width: 30px;
            height: 2px;
            background: #ff7675;
        }

        .footer-section ul {
            list-style: none;
            padding: 0;
        }

        .footer-section ul li {
            margin-bottom: 0.8rem;
        }

        .footer-section ul li a {
            color: #b2bec3;
            text-decoration: none;
            transition: all 0.3s ease;
            display: inline-block;
        }

        .footer-section ul li a:hover {
            color: #ff7675;
            transform: translateX(5px); /* Di chuyển nhẹ sang phải khi hover */
        }

        .social-icons {
            display: flex;
            gap: 15px;
        }

        .social-icons a {
            font-size: 1.5rem;
            color: #b2bec3;
            transition: 0.3s;
        }

        .social-icons a:hover {
            color: #ff7675;
            transform: translateY(-3px);
        }

        .footer-bottom {
            margin-top: 4rem;
            padding-top: 1.5rem;
            border-top: 1px solid #636e72;
            color: #636e72;
            text-align: center;
            font-size: 0.9rem;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .nav-links { display: none; }
            .hero h1 { font-size: 2.2rem; }
            .hero-content { padding: 1.5rem; width: 90%; }

            /* Trên mobile thì footer tự động xếp dọc lại cho dễ đọc */
            .footer-content {
                flex-direction: column;
                gap: 40px;
            }
        }
    </style>
</head>
<body>
<header>
    <nav class="container">
        <div class="logo">
            <a href="homepage.jsp" style="text-decoration: none; color: inherit; display: flex; align-items: center; gap: 8px;">
                <i class="fas fa-heart" style="color: #ff6b6b;"></i> Thiệp & Hoa
            </a>
        </div>
        <%
            String email = (String) session.getAttribute("email");
            Object roleObj = session.getAttribute("role");
            int role = (roleObj != null) ? (int) roleObj : 0;
        %>
        <ul class="nav-links">
            <% if(email != null && role == 1){ %>
            <li><a href="admin_dashboard.jsp"><i class="fas fa-cogs"></i> Quản lý</a></li>
            <% } %>
            <li><a href="ProductServlet?action=card"><i class="far fa-envelope"></i> Thiệp</a></li>
            <li><a href="ProductServlet?action=flower"><i class="fas fa-fan"></i> Hoa</a></li>
            <% if(email == null){ %>
            <li><a href="login.jsp"><i class="fas fa-user-circle"></i> Đăng nhập</a></li>
            <% }else{ %>
            <li><a href="LogoutServlet"><i class="fas fa-sign-out-alt"></i> Thoát</a></li>
            <% } %>
            <li><a href="cart.jsp"><i class="fas fa-shopping-bag"></i> Giỏ hàng</a></li>
        </ul>
    </nav>
</header>

<% if (request.getParameter("message") != null) { %>
<script>alert("Thêm vào giỏ hàng thành công!");</script>
<% } %>

<section id="home" class="hero">
    <div class="container">
        <div class="hero-content">
            <h1>Gửi Trọn Yêu Thương</h1>
            <p>Những đóa hoa tươi thắm và tấm thiệp ý nghĩa cho người đặc biệt.</p>
            <div class="cta-buttons">
                <a href="ProductServlet?action=card" class="btn btn-primary">
                    <i class="fas fa-envelope-open-text"></i> Chọn Thiệp
                </a>
                <a href="ProductServlet?action=flower" class="btn btn-secondary">
                    <i class="fas fa-leaf"></i> Chọn Hoa
                </a>
            </div>
        </div>
    </div>
</section>

<section class="features">
    <div class="container">
        <div class="features-grid">
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-paint-brush"></i>
                </div>
                <h3>Thiết Kế Tinh Tế</h3>
                <p>Mỗi tấm thiệp là một tác phẩm nghệ thuật, phù hợp mọi dịp lễ.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-truck"></i>
                </div>
                <h3>Giao Hàng Nhanh</h3>
                <p>Cam kết đúng giờ để khoảnh khắc bất ngờ luôn trọn vẹn.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-sun"></i>
                </div>
                <h3>Hoa Tươi Mỗi Ngày</h3>
                <p>Nhập mới mỗi sáng sớm, giữ độ tươi lâu nhất.</p>
            </div>
        </div>
    </div>
</section>

<%@ page import="model.bo.ProductBo" %>
<%@ page import="java.util.List" %>
<%
    ProductBo productBo = new ProductBo();
    List<Product> products = productBo.getAllProducts();
    int displayCount = (products != null) ? Math.min(products.size(), 3) : 0;
%>
<section id="products" class="products">
    <div class="container">
        <h2 class="section-title">Bộ Sưu Tập Nổi Bật</h2>
        <div class="products-grid">
            <%
                if (products != null && !products.isEmpty()) {
                    for (int i = 0; i < displayCount; i++) {
                        Product product = products.get(i);
            %>
            <div class="product-card">
                <div class="product-image">
                    <img src="<%= product.getImageUrl() %>" alt="<%= product.getName() %>" style="width:100%; height:100%; object-fit:cover;">
                </div>
                <div class="product-content">
                    <h3><%= product.getName() %></h3>
                    <p><%= product.getDescription() %></p>
                    <div class="product-price"><%= String.format("%,d", product.getPrice().intValue()) %>đ</div>
                    <a href="ProductServlet?action=view&id=<%= product.getId() %>" class="btn btn-secondary" style="font-size: 0.9rem; padding: 10px 25px;">Xem ngay</a>
                </div>
            </div>
            <%
                }
            } else {
            %>
            <p style="text-align: center; width: 100%; grid-column: 1/-1;">Đang cập nhật sản phẩm...</p>
            <%
                }
            %>
        </div>
    </div>
</section>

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
                <div class="social-icons">
                    <a href="#"><i class="fab fa-facebook"></i></a>
                    <a href="#"><i class="fab fa-instagram"></i></a>
                    <a href="#"><i class="fab fa-tiktok"></i></a>
                    <a href="#"><i class="fab fa-pinterest"></i></a>
                </div>
            </div>
        </div>

        <div class="footer-bottom">
            <p>&copy; 2025 Thiệp và Hoa | Thiết kế bởi Đại học Bách khoa Đà Nẵng</p>
        </div>
    </div>
</footer>

<script>
    // Smooth scrolling
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                target.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });

    // Header scroll effect
    window.addEventListener('scroll', () => {
        const header = document.querySelector('header');
        if (window.scrollY > 50) {
            header.style.background = 'rgba(255, 255, 255, 0.98)';
            header.style.boxShadow = '0 4px 15px rgba(0, 0, 0, 0.1)';
        } else {
            header.style.background = 'rgba(255, 255, 255, 0.9)';
            header.style.boxShadow = '0 4px 20px rgba(255, 107, 107, 0.1)';
        }
    });
</script>
</body>
</html>