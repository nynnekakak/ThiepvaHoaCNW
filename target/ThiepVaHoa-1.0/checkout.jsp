<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.bean.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.math.BigDecimal" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh toán - Thiệp và Hoa</title>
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
            padding-bottom: 40px;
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

        /* --- 2. CONTAINER --- */
        .container {
            max-width: 700px; /* Form thanh toán hẹp hơn chút cho đẹp */
            margin: 40px auto;
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(20px);
            padding: 3rem;
            border-radius: 20px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.3);
            position: relative;
            z-index: 1;
        }

        /* --- 3. TYPOGRAPHY --- */
        h1 {
            text-align: center;
            margin-bottom: 2rem;
            font-size: 2rem;
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            font-weight: 800;
        }

        h2 {
            font-size: 1.2rem;
            color: #555;
            margin: 2rem 0 1rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid #eee;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 700;
        }

        /* --- 4. FORM ELEMENTS --- */
        .form-group {
            margin-bottom: 1.2rem;
            display: flex;
            flex-direction: column;
        }

        label {
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: #444;
            font-size: 0.95rem;
        }

        .required { color: #ff6b6b; }

        input, textarea, select {
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 10px;
            font-size: 1rem;
            resize: vertical;
            transition: 0.3s;
            background: #fdfdfd;
        }

        input:focus, textarea:focus, select:focus {
            outline: none;
            border-color: #4ecdc4; /* Màu xanh mint khi focus */
            box-shadow: 0 0 0 3px rgba(78, 205, 196, 0.15);
            background: #fff;
        }

        input[readonly] {
            background: #f0f0f0;
            color: #777;
            cursor: not-allowed;
        }

        /* --- 5. PAYMENT METHODS --- */
        .payment-method {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }

        .payment-option {
            position: relative;
        }

        .payment-option input[type="radio"] {
            display: none; /* Ẩn nút radio mặc định */
        }

        .payment-label {
            display: flex;
            align-items: center;
            padding: 15px;
            border: 2px solid #eee;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .payment-label i {
            font-size: 1.5rem;
            margin-right: 15px;
            color: #aaa;
            transition: 0.3s;
        }

        /* Hiệu ứng khi chọn phương thức thanh toán */
        .payment-option input[type="radio"]:checked + .payment-label {
            border-color: #ff6b6b;
            background-color: #fff5f5;
        }

        .payment-option input[type="radio"]:checked + .payment-label i {
            color: #ff6b6b;
        }

        /* --- 6. ORDER SUMMARY --- */
        .order-summary {
            background: #fafafa;
            border: 1px dashed #ddd;
            border-radius: 12px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
        }

        .order-item {
            display: flex;
            justify-content: space-between;
            padding: 0.8rem 0;
            border-bottom: 1px solid #eee;
            font-size: 0.95rem;
        }

        .order-item:last-child { border-bottom: none; }

        .item-name { font-weight: 600; color: #333; }
        .item-quantity { font-size: 0.85rem; color: #888; margin-top: 2px; }
        .item-price { font-weight: 600; color: #555; }

        .order-total {
            display: flex;
            justify-content: space-between;
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 2px solid #eee;
            font-size: 1.2rem;
            font-weight: 700;
        }

        .total-amount { color: #ff6b6b; }

        /* --- 7. BUTTONS & CHECKBOX --- */
        .btn {
            width: 100%;
            padding: 15px;
            font-size: 1.1rem;
            font-weight: 600;
            border: none;
            border-radius: 50px;
            color: #fff;
            /* Gradient Cam/Hồng */
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(255, 107, 107, 0.3);
            margin-top: 1rem;
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(255, 107, 107, 0.5);
        }

        .btn-back {
            display: inline-block;
            margin-top: 1rem;
            text-align: center;
            width: 100%;
            text-decoration: none;
            color: #888;
            font-size: 0.9rem;
            transition: 0.3s;
        }
        .btn-back:hover { color: #ff6b6b; }

        /* Custom Checkbox */
        .terms { margin: 1.5rem 0; }

        .checkbox-container {
            display: flex;
            align-items: center;
            cursor: pointer;
            user-select: none;
            font-size: 0.9rem;
            color: #666;
        }

        .checkbox-container input {
            width: auto;
            margin-right: 10px;
            accent-color: #4ecdc4; /* Màu checkbox */
            width: 18px;
            height: 18px;
            cursor: pointer;
        }

        /* --- RESPONSIVE --- */
        @media (max-width: 576px) {
            .container { padding: 1.5rem; width: 95%; margin: 20px auto; }
        }
    </style>
</head>
<body>

<%
    // Lấy giỏ hàng để hiển thị
    Cart cart = (Cart) session.getAttribute("cart");
    BigDecimal totalPrice = (cart != null) ? cart.getTotalPrice() : BigDecimal.ZERO;
    String formattedTotal = (cart != null) ? cart.getFormattedTotalPrice() : "0₫";

    // Lấy thông tin user nếu có
    String email = (String) session.getAttribute("email");
%>

<div class="container">
    <h1><i class="fas fa-credit-card"></i> Thanh Toán</h1>

    <form action="Order" method="POST" onsubmit="return validateCheckoutForm()" id="checkoutForm">

        <h2><i class="far fa-user"></i> Thông tin giao hàng</h2>
        <div class="form-group">
            <label for="fullName">Họ và tên <span class="required">*</span></label>
            <input type="text" id="fullName" name="fullName" placeholder="Nhập họ tên của bạn" required>
        </div>
        <div class="form-group">
            <label for="phone">Số điện thoại <span class="required">*</span></label>
            <input type="tel" id="phone" name="phone" placeholder="Ví dụ: 0905..." pattern="[0-9]{10,11}" required>
        </div>
        <div class="form-group">
            <label for="email">Email <span class="required">*</span></label>
            <input type="email" id="email" name="email"
                   value="<%= email != null ? email : "" %>"
                <%= email != null ? "readonly" : "" %> required placeholder="email@example.com">
        </div>

        <div class="form-group">
            <label for="deliveryAddress">Địa chỉ nhận hàng <span class="required">*</span></label>
            <textarea id="deliveryAddress" name="deliveryAddress" rows="3" placeholder="Số nhà, tên đường, phường/xã..." required></textarea>
        </div>
        <div class="form-group">
            <label for="deliveryTime">Thời gian mong muốn <span class="required">*</span></label>
            <input type="datetime-local" id="deliveryTime" name="deliveryTime" required>
        </div>

        <h2><i class="far fa-credit-card"></i> Phương thức thanh toán</h2>
        <div class="form-group">
            <div class="payment-method">
                <div class="payment-option">
                    <input type="radio" id="cod" name="paymentMethod" value="COD" checked>
                    <label class="payment-label" for="cod">
                        <i class="fas fa-money-bill-wave"></i>
                        <span>Thanh toán khi nhận hàng (COD)</span>
                    </label>
                </div>
                <div class="payment-option">
                    <input type="radio" id="bank" name="paymentMethod" value="BANK_TRANSFER">
                    <label class="payment-label" for="bank">
                        <i class="fas fa-university"></i>
                        <span>Chuyển khoản ngân hàng</span>
                    </label>
                </div>
            </div>
        </div>

        <h2><i class="fas fa-receipt"></i> Đơn hàng của bạn</h2>
        <div class="order-summary">
            <% if (cart != null && !cart.getItems().isEmpty()) {
                for (CartItem item : cart.getItems()) {
                    Product product = item.getProduct();
            %>
            <div class="order-item">
                <div class="item-info">
                    <div class="item-name"><%= product.getName() %></div>
                    <div class="item-quantity">x <%= item.getQuantity() %></div>
                </div>
                <div class="item-price">
                    <%= String.format("%,.0f₫", product.getPrice().multiply(new BigDecimal(item.getQuantity()))) %>
                </div>
            </div>
            <% }
            } %>
            <div class="order-total">
                <span>Tổng thanh toán:</span>
                <span class="total-amount"><%= formattedTotal %></span>
            </div>
        </div>

        <div class="form-group terms">
            <label class="checkbox-container">
                <input type="checkbox" id="agreeTerms" required>
                <span>Tôi đồng ý với <a href="#" style="color: #ff6b6b; text-decoration: none;">điều khoản mua hàng</a></span>
            </label>
        </div>

        <input type="hidden" name="action" value="add">
        <input type="hidden" name="userId" value="<%= session.getAttribute("userId") != null ? session.getAttribute("userId") : "GUEST" %>">
        <input type="hidden" name="totalPrice" id="totalPriceInput" value="<%= totalPrice.toString() %>">
        <input type="hidden" name="status" value="PENDING">

        <button type="submit" class="btn">
            <i class="fas fa-check-circle"></i> Xác Nhận Đặt Hàng
        </button>

        <a href="cart.jsp" class="btn-back">
            <i class="fas fa-arrow-left"></i> Quay lại giỏ hàng
        </a>
    </form>

    <script>
        function validateCheckoutForm() {
            const deliveryTime = new Date(document.getElementById('deliveryTime').value);
            const now = new Date();

            if (deliveryTime <= now) {
                alert('Vui lòng chọn thời gian giao hàng trong tương lai!');
                return false;
            }

            if (!document.getElementById('agreeTerms').checked) {
                alert('Bạn cần đồng ý với điều khoản dịch vụ.');
                return false;
            }

            return true;
        }

        // Set default time (2 tiếng sau thời điểm hiện tại)
        document.addEventListener('DOMContentLoaded', function() {
            const now = new Date();
            now.setHours(now.getHours() + 2);
            now.setMinutes(0, 0, 0);

            const year = now.getFullYear();
            const month = String(now.getMonth() + 1).padStart(2, '0');
            const day = String(now.getDate()).padStart(2, '0');
            const hours = String(now.getHours()).padStart(2, '0');
            const minutes = String(now.getMinutes()).padStart(2, '0');

            const formattedDateTime = `${year}-${month}-${day}T${hours}:${minutes}`;
            document.getElementById('deliveryTime').value = formattedDateTime;
            document.getElementById('deliveryTime').min = new Date().toISOString().slice(0, 16);
        });
    </script>
</div>
</body>
</html>