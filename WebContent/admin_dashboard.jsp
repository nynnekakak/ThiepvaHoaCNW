<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản trị hệ thống - Thiệp và Hoa</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            /* MÀU NỀN ĐỎ MẬN THEO YÊU CẦU */
            background: #993333;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #4a4a4a;
        }

        /* Lớp phủ hạt (Grain) giống các trang trước */
        body::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><pattern id="grain" width="100" height="100" patternUnits="userSpaceOnUse"><circle cx="25" cy="25" r="1" fill="white" opacity="0.1"/><circle cx="75" cy="75" r="1" fill="white" opacity="0.1"/><circle cx="50" cy="10" r="0.5" fill="white" opacity="0.1"/><circle cx="10" cy="60" r="0.5" fill="white" opacity="0.1"/><circle cx="90" cy="40" r="0.5" fill="white" opacity="0.1"/></pattern></defs><rect width="100" height="100" fill="url(%23grain)"/></svg>');
            pointer-events: none;
        }

        .dashboard-container {
            background: rgba(255, 255, 255, 0.96);
            backdrop-filter: blur(10px);
            width: 90%;
            max-width: 1000px;
            padding: 3rem;
            border-radius: 25px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.3);
            position: relative;
            z-index: 1;
        }

        .header-section {
            text-align: center;
            margin-bottom: 3rem;
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 1.5rem;
        }

        .header-section h1 {
            font-size: 2.2rem;
            margin-bottom: 0.5rem;
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .header-section p {
            color: #888;
            font-size: 1rem;
        }

        /* GRID LAYOUT CHO CÁC CHỨC NĂNG */
        /* GRID LAYOUT CHO CÁC CHỨC NĂNG */
        .admin-grid {
            display: grid;

            /* SỬA DÒNG NÀY: Ép buộc chia thành 4 cột bằng nhau */
            grid-template-columns: repeat(4, 1fr);

            gap: 1.5rem; /* Giảm khoảng cách một chút để các thẻ đỡ bị chật */
            list-style: none;
        }

        /* Style cho từng thẻ Card */
        .card-link {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            background: #fff;
            padding: 2.5rem 1.5rem;
            border-radius: 20px;
            text-decoration: none;
            color: #4a4a4a;
            border: 1px solid #eee;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275); /* Hiệu ứng nảy */
            box-shadow: 0 10px 20px rgba(0,0,0,0.05);
            height: 100%;
        }

        .card-link:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
            border-color: #ff6b6b;
        }

        .icon-box {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            margin-bottom: 1.5rem;
            transition: transform 0.3s ease;
        }

        .card-link:hover .icon-box {
            transform: scale(1.1) rotate(5deg);
        }

        /* Màu sắc riêng cho từng loại icon */
        /* 1. Doanh thu (Primary Color: Cam/Hồng) */
        .finance .icon-box {
            background: rgba(255, 107, 107, 0.1);
            color: #ff6b6b;
        }

        /* 2. Quản lý CRUD (Secondary Color: Xanh Mint) */
        .crud .icon-box {
            background: rgba(78, 205, 196, 0.1);
            color: #4ecdc4;
        }

        /* 3. Đơn hàng (Dùng màu Tím/Xanh đậm cho khác biệt chút) */
        .orders .icon-box {
            background: rgba(108, 92, 231, 0.1);
            color: #6c5ce7;
        }

        /* 4. Trang chủ (Màu xám trung tính) */
        .home .icon-box {
            background: rgba(100, 100, 100, 0.1);
            color: #636e72;
        }

        .card-title {
            font-weight: 600;
            font-size: 1.1rem;
            margin-bottom: 0.5rem;
        }

        .card-desc {
            font-size: 0.85rem;
            color: #999;
            text-align: center;
        }

        @media (max-width: 768px) {
            .dashboard-container {
                padding: 1.5rem;
                width: 95%;
            }
            .admin-grid {
                grid-template-columns: 1fr; /* Xếp dọc trên điện thoại */
            }
            .card-link {
                flex-direction: row; /* Icon nằm ngang bên cạnh chữ */
                padding: 1.5rem;
                justify-content: flex-start;
                gap: 1.5rem;
            }
            .icon-box {
                margin-bottom: 0;
                width: 50px;
                height: 50px;
                font-size: 1.2rem;
            }
            .text-content {
                text-align: left;
            }
            .card-desc {
                text-align: left;
            }
        }
    </style>
</head>
<body>
<div class="dashboard-container">
    <div class="header-section">
        <h1><i class="fas fa-user-shield"></i> Bảng Điều Khiển</h1>
        <p>Chào mừng quản trị viên quay trở lại hệ thống</p>
    </div>

    <ul class="admin-grid">
        <li>
            <a href="${pageContext.request.contextPath}/FinancialReport" class="card-link finance">
                <div class="icon-box">
                    <i class="fas fa-chart-line"></i>
                </div>
                <div class="text-content">
                    <div class="card-title">Thống Kê Doanh Thu</div>
                    <div class="card-desc">Xem báo cáo tài chính và biểu đồ tăng trưởng</div>
                </div>
            </a>
        </li>

        <li>
            <a href="ProductServlet?action=list" class="card-link crud">
                <div class="icon-box">
                    <i class="fas fa-edit"></i>
                </div>
                <div class="text-content">
                    <div class="card-title">Quản Lý Sản Phẩm</div>
                    <div class="card-desc">Thêm, sửa, xóa thiệp và các loại hoa</div>
                </div>
            </a>
        </li>

        <li>
            <a href="Order" class="card-link orders">
                <div class="icon-box">
                    <i class="fas fa-shopping-basket"></i>
                </div>
                <div class="text-content">
                    <div class="card-title">Quản Lý Đơn Hàng</div>
                    <div class="card-desc">Theo dõi trạng thái và xử lý đơn đặt hàng</div>
                </div>
            </a>
        </li>

        <li>
            <a href="homepage.jsp" class="card-link home">
                <div class="icon-box">
                    <i class="fas fa-home"></i>
                </div>
                <div class="text-content">
                    <div class="card-title">Về Trang Chủ</div>
                    <div class="card-desc">Quay lại giao diện người dùng chính</div>
                </div>
            </a>
        </li>
    </ul>
</div>
</body>
</html>