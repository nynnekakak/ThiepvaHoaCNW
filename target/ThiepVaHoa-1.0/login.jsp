<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - Thiệp và Hoa</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        /* Header styles kept if needed later */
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
            padding: 1.5rem 0;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #993333;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            /* overflow: hidden;  Removed to allow scrolling on small screens if needed */
            overflow-x: hidden; /* Only hide horizontal overflow */
        }

        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><pattern id="grain" width="100" height="100" patternUnits="userSpaceOnUse"><circle cx="25" cy="25" r="1" fill="white" opacity="0.1"/><circle cx="75" cy="75" r="1" fill="white" opacity="0.1"/><circle cx="50" cy="10" r="0.5" fill="white" opacity="0.1"/><circle cx="10" cy="60" r="0.5" fill="white" opacity="0.1"/><circle cx="90" cy="40" r="0.5" fill="white" opacity="0.1"/></pattern></defs><rect width="100" height="100" fill="url(%23grain)"/></svg>');
            pointer-events: none;
            z-index: -1; /* Ensure grain is way back */
        }

        /* --- CẬP NHẬT CSS CHO PHẦN TRANG TRÍ --- */

        /* 1. Định nghĩa chuyển động lắc lư cho bông hoa (Bên trái) */
        @keyframes flowerSway {
            0% { transform: rotate(-45deg); }  /* Vị trí ban đầu: Nghiêng trái 45 độ */
            50% { transform: rotate(-35deg); } /* Giữa chu kỳ: Nghiêng ít hơn một chút */
            100% { transform: rotate(-45deg); } /* Kết thúc: Quay về vị trí đầu */
        }

        /* 2. Định nghĩa chuyển động trôi nhẹ cho bức thư (Bên phải) */
        @keyframes letterFloat {
            0%, 100% { transform: translateY(0) rotate(10deg); }
            50% { transform: translateY(-15px) rotate(12deg); }
        }

        .decoration-container {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            z-index: 0;
            pointer-events: none;
            display: flex;
            align-items: center;
            height: 100%;
            max-height: 90vh;
            width: auto;
        }

        .deco-left {
            left: 1%; /* Kéo sang trái một chút để gốc cây ẩn vào mép màn hình */
            transform: rotate(90deg);
            justify-content: flex-start;
        }

        .deco-right {
            right: 2%;
            justify-content: flex-end;
        }

        .deco-img {
            max-height: 100%;
            max-width: 400px;
            height: auto;
            object-fit: contain;
            filter: drop-shadow(0 15px 25px rgba(0,0,0,0.4));
            opacity: 0.95;

            /* Dòng quan trọng: Đặt tâm xoay ở dưới đáy ảnh (gốc cây) */
            transform-origin: bottom center;
        }

        /* ÁP DỤNG ANIMATION TỰ ĐỘNG CHẠY */

        /* Bông hoa bên trái: Tự động lắc lư */
        .deco-left .deco-img {
            /* Tên animation | thời gian 1 vòng | kiểu chuyển động | lặp vô hạn */
            animation: flowerSway 5s ease-in-out infinite;
        }

        /* Bức thư bên phải: Tự động trôi nhẹ */
        .deco-right .deco-img {
            animation: letterFloat 6s ease-in-out infinite;
        }

        /* Ẩn trên màn hình nhỏ */
        @media (max-width: 1100px) {
            .decoration-container {
                display: none;
            }
        }
        /* ---------------------------------------------------- */


        .login-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 25px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.2);
            padding: 3rem;
            width: 100%;
            max-width: 400px;
            position: relative;
            z-index: 1; /* Đảm bảo nằm trên các hình trang trí */
            border: 1px solid rgba(255, 255, 255, 0.2);
            margin: 2rem; /* Thêm margin để tránh sát viền trên mobile */
        }

        .login-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        /* ... (Các CSS cũ giữ nguyên) ... */

        .login-title {
            font-size: 1.8rem;
            color: #333;
            margin-bottom: 0.5rem;
            font-weight: 600;
        }

        .login-subtitle {
            color: #666;
            font-size: 1rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: #333;
            font-weight: 500;
            font-size: 0.95rem;
        }

        .input-wrapper {
            position: relative;
        }

        .form-group input {
            width: 100%;
            padding: 15px 20px 15px 50px;
            border: 2px solid #e1e5e9;
            border-radius: 15px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: rgba(255, 255, 255, 0.8);
        }

        .form-group input:focus {
            outline: none;
            border-color: #4ecdc4;
            box-shadow: 0 0 0 3px rgba(78, 205, 196, 0.1);
            transform: translateY(-2px);
        }

        .input-icon {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: #4ecdc4;
            font-size: 1.2rem;
        }

        .remember-forgot {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            font-size: 0.9rem;
        }

        .remember-me {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .remember-me input[type="checkbox"] {
            width: auto;
            margin: 0;
        }

        .forgot-password {
            color: #4ecdc4;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .forgot-password:hover {
            color: #45b7d1;
        }

        .login-btn {
            width: 100%;
            padding: 15px;
            background: #993333;
            color: white;
            border: none;
            border-radius: 15px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .login-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }

        .login-btn:hover::before {
            left: 100%;
        }

        .login-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(255, 107, 107, 0.3);
        }

        .register-link {
            text-align: center;
            color: #666;
            font-size: 0.95rem;
            margin-top: 1.5rem;
        }

        .register-link a {
            color: #4ecdc4;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .register-link a:hover {
            color: #45b7d1;
        }

        .floating-shapes {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            overflow: hidden;
            pointer-events: none;
            z-index: -1; /* Ensure shapes are behind everything */
        }

        .shape {
            position: absolute;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            animation: float 6s ease-in-out infinite;
        }

        .shape:nth-child(1) {
            width: 80px;
            height: 80px;
            top: 20%;
            left: 10%;
            animation-delay: 0s;
        }

        .shape:nth-child(2) {
            width: 60px;
            height: 60px;
            top: 60%;
            right: 10%;
            animation-delay: 2s;
        }

        .shape:nth-child(3) {
            width: 40px;
            height: 40px;
            top: 80%;
            left: 20%;
            animation-delay: 4s;
        }
        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(180deg); }
        }

        @media (max-width: 480px) {
            .login-container {
                margin: 1rem;
                padding: 2rem;
            }
        }
    </style>
</head>
<body>
<div class="floating-shapes">
    <div class="shape"></div>
    <div class="shape"></div>
    <div class="shape"></div>
</div>

<div class="decoration-container deco-left">
    <svg class="deco-img" width="300" height="400" viewBox="0 0 200 300" xmlns="http://www.w3.org/2000/svg">
        <path d="M100,280 Q90,200 100,150" stroke="#4CAF50" stroke-width="4" fill="none"/>
        <path d="M100,200 Q70,190 60,170 Q70,210 100,210" fill="#4CAF50"/>
        <path d="M100,240 Q130,230 140,210 Q130,250 100,250" fill="#4CAF50"/>

        <g transform="translate(100,100)">
            <ellipse cx="0" cy="-30" rx="15" ry="35" fill="#ff9ff3" transform="rotate(0)"/>
            <ellipse cx="0" cy="-30" rx="15" ry="35" fill="#ff9ff3" transform="rotate(72)"/>
            <ellipse cx="0" cy="-30" rx="15" ry="35" fill="#ff9ff3" transform="rotate(144)"/>
            <ellipse cx="0" cy="-30" rx="15" ry="35" fill="#ff9ff3" transform="rotate(216)"/>
            <ellipse cx="0" cy="-30" rx="15" ry="35" fill="#ff9ff3" transform="rotate(288)"/>
            <circle cx="0" cy="0" r="15" fill="#feca57"/>
        </g>
    </svg>
</div>

<div class="decoration-container deco-right">
    <svg class="deco-img" width="300" height="400" viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg" style="transform: rotate(10deg);">
        <rect x="55" y="55" width="140" height="100" rx="5" fill="rgba(0,0,0,0.1)"/>

        <rect x="50" y="50" width="140" height="100" rx="5" fill="#fff" stroke="#ddd" stroke-width="1"/>

        <path d="M50,50 L120,110 L190,50" fill="#f8f9fa" stroke="#e1e5e9" stroke-width="2"/>

        <circle cx="120" cy="100" r="15" fill="#ff6b6b" opacity="0.2"/>
        <path d="M120,105 L115,98 A5,5 0 0,1 125,98 Z" fill="#ff6b6b" transform="translate(0, -2)"/>

        <line x1="70" y1="120" x2="170" y2="120" stroke="#eee" stroke-width="2"/>
        <line x1="70" y1="130" x2="150" y2="130" stroke="#eee" stroke-width="2"/>

        <g transform="translate(180, 140) scale(0.4)">
            <circle cx="0" cy="0" r="20" fill="#54a0ff"/>
            <circle cx="0" cy="0" r="10" fill="#fff"/>
        </g>
    </svg>
</div>


<div class="login-container">
    <%-- Display success message after registration --%>
    <% String success = (String) request.getAttribute("success");
        if (success != null) { %>
    <div class="success-message" style="color: #4CAF50; background: #e8f5e9; padding: 10px; border-radius: 4px; margin-bottom: 20px; text-align: center;">
        <%= success %>
    </div>
    <% } %>

    <%-- Display error message if any --%>
    <% String error = (String) request.getAttribute("error");
        if (error != null) { %>
    <div class="error-message" style="color: #f44336; background: #ffebee; padding: 10px; border-radius: 4px; margin-bottom: 20px; text-align: center;">
        <%= error %>
    </div>
    <% } %>

    <div class="login-header">
        <h1 class="login-title">Đăng nhập</h1>
        <p class="login-subtitle">Chào mừng bạn quay trở lại!</p>
    </div>

    <form action="userServlet?action=login" method="post">
        <div class="form-group">
            <label for="email">Email</label>
            <div class="input-wrapper">
                <i class="fas fa-envelope input-icon"></i>
                <input type="email" id="email" name="email" placeholder="Nhập email" required>
            </div>
        </div>

        <div class="form-group">
            <label for="password">Mật khẩu</label>
            <div class="input-wrapper">
                <i class="fas fa-lock input-icon"></i>
                <input type="password" id="password" name="password" placeholder="Nhập mật khẩu" required>
            </div>
        </div>

        <div class="remember-forgot">
            <label class="remember-me">
                <input type="checkbox" name="remember">
                <span>Ghi nhớ đăng nhập</span>
            </label>
            <a href="#" class="forgot-password">Quên mật khẩu?</a>
        </div>

        <button type="submit" class="login-btn">
            <i class="fas fa-sign-in-alt"></i> Đăng nhập
        </button>
    </form>

    <div class="register-link">
        Chưa có tài khoản? <a href="register.jsp">Đăng ký ngay</a>
    </div>
</div>

<script>
    // Add some interactive effects
    document.querySelectorAll('input').forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.style.transform = 'scale(1.02)';
        });

        input.addEventListener('blur', function() {
            this.parentElement.style.transform = 'scale(1)';
        });
    });

    // Form submission animation
    document.querySelector('form').addEventListener('submit', function(e) {
        // Simple check to prevent animation if form is invalid
        if(!e.target.checkValidity()) return;

        const btn = document.querySelector('.login-btn');
        btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Đang đăng nhập...';
        btn.style.opacity = '0.8';
    });
</script>
</body>
</html>