<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Set response content type and encoding
    response.setContentType("text/html; charset=UTF-8");
    response.setCharacterEncoding("UTF-8");
    request.setCharacterEncoding("UTF-8");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="Content-Language" content="vi">
    <title>Đăng ký - Thiệp và Hoa</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* --- 1. SETUP BACKGROUND GIỐNG LOGIN --- */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #993333; /* Màu đỏ mận đồng bộ */
            min-height: 100vh;
            display: flex; /* Dùng flex để căn giữa form theo chiều dọc */
            align-items: center;
            justify-content: center;
            position: relative;
            overflow-x: hidden;
            padding: 2rem 0;
        }

        /* Lớp phủ nhiễu hạt (Grain texture) */
        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><pattern id="grain" width="100" height="100" patternUnits="userSpaceOnUse"><circle cx="25" cy="25" r="1" fill="white" opacity="0.1"/><circle cx="75" cy="75" r="1" fill="white" opacity="0.1"/><circle cx="50" cy="10" r="0.5" fill="white" opacity="0.1"/><circle cx="10" cy="60" r="0.5" fill="white" opacity="0.1"/><circle cx="90" cy="40" r="0.5" fill="white" opacity="0.1"/></pattern></defs><rect width="100" height="100" fill="url(%23grain)"/></svg>');
            pointer-events: none;
            z-index: -1;
            /* Cho background dính chặt khi scroll */
            background-attachment: fixed;
            height: 100%;
        }

        /* --- 2. CSS CHO TRANG TRÍ (HOA & THIỆP) --- */

        /* Animation lắc lư cho cụm hoa */
        @keyframes flowerSway {
            0% { transform: rotate(-10deg); }
            50% { transform: rotate(0deg); }
            100% { transform: rotate(-10deg); }
        }

        /* Animation trôi cho thiệp */
        @keyframes letterFloat {
            0%, 100% { transform: translateY(0) rotate(10deg); }
            50% { transform: translateY(-15px) rotate(12deg); }
        }

        .decoration-container {
            position: fixed; /* Dùng fixed để nó đứng yên khi cuộn form dài */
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
            left: 2%;
            justify-content: flex-start;
        }

        .deco-right {
            right: 2%;
            justify-content: flex-end;
        }

        .deco-img {
            max-height: 90vh; /* Giới hạn chiều cao */
            width: 350px;
            height: auto;
            filter: drop-shadow(0 15px 25px rgba(0,0,0,0.4));
            opacity: 0.95;
            transform-origin: bottom center; /* Tâm xoay ở gốc */
        }

        /* Áp dụng animation */
        .deco-left .deco-img {
            animation: flowerSway 6s ease-in-out infinite;
        }

        .deco-right .deco-img {
            animation: letterFloat 7s ease-in-out infinite;
        }

        /* Ẩn trang trí trên màn hình nhỏ (Tablet/Mobile) */
        @media (max-width: 1200px) {
            .decoration-container {
                display: none;
            }
        }


        /* --- 3. CONTAINER FORM --- */
        .register-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 25px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.2);
            padding: 3rem;
            width: 100%;
            max-width: 500px;
            position: relative;
            z-index: 1;
            border: 1px solid rgba(255, 255, 255, 0.2);
            margin: 2rem auto;
        }

        .register-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .register-title {
            font-size: 1.8rem;
            color: #333;
            margin-bottom: 0.5rem;
            font-weight: 600;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1.5fr 2.5fr;
            gap: 1rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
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

        .password-toggle {
            position: absolute;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: #666;
            cursor: pointer;
            font-size: 1.1rem;
            transition: color 0.3s ease;
        }

        .password-toggle:hover {
            color: #4ecdc4;
        }

        .terms-privacy {
            display: flex;
            align-items: flex-start;
            gap: 0.5rem;
            margin-bottom: 2rem;
            font-size: 0.9rem;
            color: #666;
        }

        .terms-privacy input[type="checkbox"] {
            width: auto;
            margin: 0;
            margin-top: 0.2rem;
        }

        .terms-privacy a {
            color: #4ecdc4;
            text-decoration: none;
            font-weight: 500;
        }

        .register-btn {
            width: 100%;
            padding: 15px;
            background: #993333; /* Đồng bộ màu nút */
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

        .register-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }

        .register-btn:hover::before {
            left: 100%;
        }

        .register-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(255, 107, 107, 0.3);
        }

        .login-link {
            text-align: center;
            color: #666;
            font-size: 0.95rem;
            margin-top: 1.5rem;
        }

        .login-link a {
            color: #4ecdc4;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .login-link a:hover {
            color: #45b7d1;
        }

        @media (max-width: 600px) {
            .register-container {
                margin: 1rem;
                padding: 2rem;
            }
            .form-row {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>

<div class="decoration-container deco-left">
    <svg class="deco-img" viewBox="0 0 300 500" xmlns="http://www.w3.org/2000/svg">
        <path d="M150,500 Q140,300 150,200" stroke="#2d3436" stroke-width="4" fill="none"/>

        <g transform="translate(150, 150) rotate(-10)">
            <path d="M0,50 Q-10,100 0,200" stroke="#2d3436" stroke-width="3" fill="none"/>
            <path d="M0,150 Q-40,140 -50,110 Q-30,170 0,170" fill="#4CAF50"/>
            <g fill="#f1c40f">
                <ellipse cx="0" cy="-40" rx="10" ry="30" transform="rotate(0)"/>
                <ellipse cx="0" cy="-40" rx="10" ry="30" transform="rotate(30)"/>
                <ellipse cx="0" cy="-40" rx="10" ry="30" transform="rotate(60)"/>
                <ellipse cx="0" cy="-40" rx="10" ry="30" transform="rotate(90)"/>
                <ellipse cx="0" cy="-40" rx="10" ry="30" transform="rotate(120)"/>
                <ellipse cx="0" cy="-40" rx="10" ry="30" transform="rotate(150)"/>
                <ellipse cx="0" cy="-40" rx="10" ry="30" transform="rotate(180)"/>
                <ellipse cx="0" cy="-40" rx="10" ry="30" transform="rotate(210)"/>
                <ellipse cx="0" cy="-40" rx="10" ry="30" transform="rotate(240)"/>
                <ellipse cx="0" cy="-40" rx="10" ry="30" transform="rotate(270)"/>
                <ellipse cx="0" cy="-40" rx="10" ry="30" transform="rotate(300)"/>
                <ellipse cx="0" cy="-40" rx="10" ry="30" transform="rotate(330)"/>
            </g>
            <circle r="25" fill="#634208"/>
        </g>

        <g transform="translate(80, 280) rotate(-20)">
            <path d="M0,0 Q20,50 70,80" stroke="#2d3436" stroke-width="3" fill="none"/>
            <path d="M40,40 Q20,30 10,50 Q30,60 40,40" fill="#2ecc71"/>
            <circle r="25" fill="#e17055"/> <circle cx="-5" cy="-5" r="20" fill="#d63031"/> <ellipse cx="0" cy="-5" rx="15" ry="10" fill="#ff7675"/> <path d="M-5,-5 Q10,-15 5,5 Q-10,15 -5,-5" fill="none" stroke="#a00000" stroke-width="1"/>
        </g>

        <g transform="translate(220, 320) rotate(15)">
            <path d="M0,0 Q-30,50 -70,80" stroke="#2d3436" stroke-width="3" fill="none"/>
            <g fill="#fff" stroke="#eee">
                <ellipse cy="-20" rx="5" ry="15" transform="rotate(0)"/>
                <ellipse cy="-20" rx="5" ry="15" transform="rotate(45)"/>
                <ellipse cy="-20" rx="5" ry="15" transform="rotate(90)"/>
                <ellipse cy="-20" rx="5" ry="15" transform="rotate(135)"/>
                <ellipse cy="-20" rx="5" ry="15" transform="rotate(180)"/>
                <ellipse cy="-20" rx="5" ry="15" transform="rotate(225)"/>
                <ellipse cy="-20" rx="5" ry="15" transform="rotate(270)"/>
                <ellipse cy="-20" rx="5" ry="15" transform="rotate(315)"/>
            </g>
            <circle r="10" fill="#fdcb6e"/>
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

<div class="register-container">
    <div class="register-header">
        <h1 class="register-title">Đăng ký</h1>
    </div>

    <%-- Display error message if any --%>
    <% String error = (String) request.getAttribute("error");
        if (error != null) { %>
    <div class="error-message" style="color: #f44336; background: #ffebee; padding: 10px; border-radius: 4px; margin-bottom: 20px; text-align: center;">
        <%= error %>
    </div>
    <% } %>

    <form action="userServlet" method="post" accept-charset="UTF-8" enctype="application/x-www-form-urlencoded">
        <input type="hidden" name="action" value="register">
        <div class="form-row">
            <div class="form-group">
                <label for="firstName">Họ</label>
                <div class="input-wrapper">
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" id="firstName" name="firstName" placeholder="Nhập họ" required>
                </div>
            </div>

            <div class="form-group">
                <label for="lastName">Tên đệm và tên</label>
                <div class="input-wrapper">
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" id="lastName" name="lastName" placeholder="Nhập tên đệm và tên" required>
                </div>
            </div>
        </div>

        <div class="form-group full-width">
            <label for="email">Email</label>
            <div class="input-wrapper">
                <i class="fas fa-envelope input-icon"></i>
                <input type="email" id="email" name="email" placeholder="Nhập email" required>
            </div>
        </div>

        <div class="form-group full-width">
            <label for="phone">Số điện thoại</label>
            <div class="input-wrapper">
                <i class="fas fa-phone input-icon"></i>
                <input type="tel" id="phone" name="phone" placeholder="Nhập số điện thoại" required>
            </div>
        </div>

        <div class="form-group full-width">
            <label for="address">Địa chỉ</label>
            <div class="input-wrapper">
                <i class="fas fa-map-marker-alt input-icon"></i>
                <input type="text" id="address" name="address" placeholder="Nhập địa chỉ" required>
            </div>
        </div>

        <div class="form-group full-width">
            <label for="password">Mật khẩu</label>
            <div class="input-wrapper">
                <i class="fas fa-lock input-icon"></i>
                <input type="password" id="password" name="password" placeholder="Tạo mật khẩu" required>
                <i class="fas fa-eye password-toggle" onclick="togglePassword('password')"></i>
            </div>
        </div>

        <div class="form-group full-width">
            <label for="confirmPassword">Xác nhận mật khẩu</label>
            <div class="input-wrapper">
                <i class="fas fa-lock input-icon"></i>
                <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Nhập lại mật khẩu" required>
                <i class="fas fa-eye password-toggle" onclick="togglePassword('confirmPassword')"></i>
            </div>
        </div>

        <div class="terms-privacy">
            <input type="checkbox" id="terms" name="terms" required>
            <label for="terms">
                Tôi đồng ý với <a href="#">Điều khoản sử dụng</a> và <a href="#">Chính sách bảo mật</a>
            </label>
        </div>

        <button type="submit" class="register-btn">
            <i class="fas fa-user-plus"></i> Đăng ký
        </button>
    </form>

    <div class="login-link">
        Đã có tài khoản? <a href="login.jsp">Đăng nhập ngay</a>
    </div>
</div>

<script>
    // Interactive effects for inputs
    document.querySelectorAll('input').forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.style.transform = 'scale(1.02)';
        });
        input.addEventListener('blur', function() {
            this.parentElement.style.transform = 'scale(1)';
        });
    });

    // Toggle password visibility
    function togglePassword(inputId) {
        const input = document.getElementById(inputId);
        const icon = input.nextElementSibling;
        if (input.type === 'password') {
            input.type = 'text';
            icon.classList.remove('fa-eye');
            icon.classList.add('fa-eye-slash');
        } else {
            input.type = 'password';
            icon.classList.remove('fa-eye-slash');
            icon.classList.add('fa-eye');
        }
    }

    // Form validation
    document.querySelector('form').addEventListener('submit', function(event) {
        const password = document.getElementById('password').value;
        const confirmPassword = document.getElementById('confirmPassword').value;
        const email = document.getElementById('email').value;
        const phone = document.getElementById('phone').value;
        const terms = document.getElementById('terms').checked;

        if (password !== confirmPassword) {
            event.preventDefault();
            alert('Mật khẩu xác nhận không khớp!');
            return false;
        }
        // Simple validation example
        if (password.length < 6) {
            event.preventDefault();
            alert('Mật khẩu phải có ít nhất 6 ký tự');
            return false;
        }
        if (!terms) {
            event.preventDefault();
            alert('Vui lòng đồng ý với Điều khoản sử dụng');
            return false;
        }
        return true;
    });
</script>
</body>
</html>