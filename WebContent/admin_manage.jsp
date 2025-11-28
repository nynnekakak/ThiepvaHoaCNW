<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="model.bean.*" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý sản phẩm - Thiệp và Hoa</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        /* --- 1. CẤU HÌNH CHUNG & BACKGROUND --- */
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #993333; /* Màu đỏ mận chủ đạo */
            min-height: 100vh;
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
            background-attachment: fixed; /* Cố định background khi scroll */
        }

        /* --- 2. CONTAINER --- */
        .container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 30px;
            background: rgba(255, 255, 255, 0.98);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.3);
            position: relative;
            z-index: 1;
        }

        h1 {
            text-align: center;
            margin-bottom: 2rem;
            font-size: 2rem;
            /* Gradient Text */
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        /* --- 3. CÁC NÚT BẤM (BUTTONS) --- */
        .header-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 20px;
            color: #fff;
            text-decoration: none;
            border-radius: 50px;
            transition: all 0.3s ease;
            font-weight: 600;
            border: none;
            cursor: pointer;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        /* Nút Thêm Mới: Xanh Mint */
        .btn-add {
            background: linear-gradient(45deg, #4ecdc4, #44a08d);
        }
        .btn-add:hover { transform: translateY(-2px); box-shadow: 0 6px 15px rgba(78, 205, 196, 0.4); }

        /* Nút Quay về: Xám */
        .btn-back {
            background: #636e72;
        }
        .btn-back:hover { background: #2d3436; }

        /* --- 4. BẢNG DỮ LIỆU (TABLE) --- */
        .table-responsive {
            overflow-x: auto;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.05);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }

        th {
            /* Header Bảng: Màu Cam San Hô */
            background: #e74c3c;
            color: #fff;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.9rem;
            white-space: nowrap;
        }

        tr:hover {
            background-color: #fff5f5; /* Hover màu hồng phấn rất nhạt */
        }

        td img {
            border-radius: 5px;
            object-fit: cover;
            border: 1px solid #eee;
        }

        /* Badge trạng thái */
        .badge {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }
        .badge-stock { background: #e8f5e9; color: #2e7d32; } /* Còn hàng: Xanh lá */
        .badge-out { background: #ffebee; color: #c62828; } /* Hết hàng: Đỏ */

        /* Hành động (Edit/Delete) */
        .actions { display: flex; gap: 10px; }

        .action-btn {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            transition: 0.2s;
            border: none;
            cursor: pointer;
        }

        .btn-edit { background: #e3f2fd; color: #1976d2; }
        .btn-edit:hover { background: #1976d2; color: white; }

        .btn-delete { background: #ffebee; color: #d32f2f; }
        .btn-delete:hover { background: #d32f2f; color: white; }


        /* --- 5. MODAL FORM --- */
        .modal {
            position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0,0,0,0.6);
            backdrop-filter: blur(5px);
            display: none;
            justify-content: center;
            align-items: center;
            z-index: 2000;
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        /* Class để JS toggle animation */
        .modal.show { display: flex; opacity: 1; }

        .modal-content {
            background: #fff;
            width: 500px;
            max-width: 90%;
            border-radius: 15px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.25);
            position: relative;
            overflow: hidden;
            animation: slideDown 0.4s ease;
        }

        @keyframes slideDown {
            from { transform: translateY(-50px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        .modal-header {
            background: #f8f9fa;
            padding: 15px 20px;
            border-bottom: 1px solid #eee;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .modal-header h2 { margin: 0; font-size: 1.2rem; color: #333; }

        .close { font-size: 24px; cursor: pointer; color: #aaa; transition: 0.2s; }
        .close:hover { color: #ff6b6b; }

        .scroll-form {
            max-height: 70vh;
            overflow-y: auto;
            padding: 20px;
        }

        .form-group { margin-bottom: 1rem; }

        label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: #555;
            font-size: 0.9rem;
        }

        input, textarea, select {
            width: 100%;
            padding: 10px 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 0.95rem;
            transition: 0.3s;
            outline: none;
        }

        input:focus, textarea:focus, select:focus {
            border-color: #4ecdc4;
            box-shadow: 0 0 0 3px rgba(78, 205, 196, 0.1);
        }

        .submit-btn {
            width: 100%;
            padding: 12px;
            background: linear-gradient(45deg, #ff6b6b, #ff8e53);
            border: none;
            color: white;
            font-size: 1rem;
            font-weight: 600;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 10px;
        }

        .submit-btn:hover {
            box-shadow: 0 5px 15px rgba(255, 107, 107, 0.3);
            transform: translateY(-2px);
        }

        /* Scrollbar đẹp cho modal */
        .scroll-form::-webkit-scrollbar { width: 8px; }
        .scroll-form::-webkit-scrollbar-track { background: #f1f1f1; }
        .scroll-form::-webkit-scrollbar-thumb { background: #ccc; border-radius: 4px; }
        .scroll-form::-webkit-scrollbar-thumb:hover { background: #aaa; }

    </style>
</head>
<body>

<%
    // Giữ nguyên logic lấy dữ liệu của bạn
    List<Category> categories = (List<Category>) request.getAttribute("categories");
    List<Product> products = (List<Product>) request.getAttribute("products");
    if(products == null){
        products = new ArrayList<>();
        // Demo data nếu null (để tránh lỗi khi chạy thử giao diện)
        // products.add(new Product(1, "Hoa Hồng Đỏ", "Lãng mạn", 150000.0, 10, "1", "https://via.placeholder.com/50", "flower", true));
        request.setAttribute("products", products);
    }
%>

<div class="container">
    <h1>Quản lý Sản Phẩm</h1>

    <div class="header-actions">
        <a href="admin_dashboard.jsp" class="btn btn-back">
            <i class="fas fa-arrow-left"></i> Quay về
        </a>
        <a href="#" class="btn btn-add" onclick="openForm()">
            <i class="fas fa-plus-circle"></i> Thêm sản phẩm
        </a>
    </div>

    <div class="table-responsive">
        <table>
            <thead>
            <tr>
                <th>ID</th>
                <th>Ảnh</th>
                <th>Tên sản phẩm</th>
                <th>Mô tả</th>
                <th>Giá</th>
                <th>Danh mục</th>
                <th>Loại</th>
                <th>Tình trạng</th>
                <th>Hành động</th>
            </tr>
            </thead>
            <tbody>
            <% if(products.isEmpty()){ %>
            <tr><td colspan="9" style="text-align:center; padding: 30px; color: #999;">Chưa có sản phẩm nào trong hệ thống.</td></tr>
            <% } else { for(Product p : products){ %>
            <tr>
                <td>#<%= p.getId() %></td>
                <td>
                    <% if(p.getImageUrl()!=null && !p.getImageUrl().isEmpty()){ %>
                    <img src="<%= p.getImageUrl() %>" width="50" height="50" alt="img">
                    <% } else { %>
                    <span style="color:#ccc; font-size:0.8rem">No IMG</span>
                    <% } %>
                </td>
                <td style="font-weight: 500; color: #333;"><%= p.getName() %></td>
                <td style="max-width: 200px; font-size: 0.9rem; color: #666;"><%= p.getDescription() %></td>
                <td style="color: #ff6b6b; font-weight: bold;"><%= String.format("%,.0f₫", p.getPrice()) %></td>
                <td><span style="background: #f0f0f0; padding: 2px 8px; border-radius: 4px; font-size: 0.85rem;"><%= p.getCategory() %></span></td>
                <td><%= p.getType().equals("flower") ? "<i class='fas fa-seedling' style='color:green'></i> Hoa" : "<i class='fas fa-envelope' style='color:orange'></i> Thiệp" %></td>
                <td>
                            <span class="badge <%= p.isAvailable() ? "badge-stock" : "badge-out" %>">
                                <%= p.isAvailable() ? "Còn hàng" : "Hết hàng" %>
                            </span>
                </td>
                <td class="actions">
                    <a href="#" class="action-btn btn-edit" title="Sửa"
                       onclick="editProduct(this, '<%= p.getId() %>')"
                       data-name="<%= p.getName() %>"
                       data-desc="<%= p.getDescription() %>"
                       data-price="<%= p.getPrice() %>"
                       data-stock="<%= p.getStock() %>"
                       data-category="<%= p.getCategory() %>"
                       data-image="<%= p.getImageUrl() %>"
                       data-type="<%= p.getType() %>"
                       data-available="<%= p.isAvailable() %>">
                        <i class="fas fa-edit"></i>
                    </a>

                    <form action="ProductServlet?action=delete&id=<%= p.getId() %>" method="post" style="display:inline;">
                        <button type="submit" class="action-btn btn-delete" title="Xóa" onclick="return confirm('Bạn có chắc chắn muốn xóa sản phẩm này?')">
                            <i class="fas fa-trash-alt"></i>
                        </button>
                    </form>
                </td>
            </tr>
            <% }} %>
            </tbody>
        </table>
    </div>
</div>

<div id="productModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h2 id="formTitle">Thêm sản phẩm</h2>
            <span class="close" onclick="closeForm()">&times;</span>
        </div>

        <div class="scroll-form">
            <% String errorMsg = (String) request.getAttribute("Error");
                if (errorMsg != null) { %>
            <div style="background: #ffebee; color: #c62828; padding: 10px; border-radius: 6px; margin-bottom: 15px; font-size: 0.9rem;">
                <i class="fas fa-exclamation-circle"></i> <%= errorMsg %>
            </div>
            <% } %>

            <form id="productForm" action="ProductServlet" method="post">
                <input type="hidden" name="action" value="add" id="formAction">
                <input type="hidden" name="id" id="productId">

                <div class="form-group">
                    <label>Tên sản phẩm <span style="color:red">*</span></label>
                    <input type="text" name="name" id="productName" required placeholder="Ví dụ: Bó hoa hồng đỏ..." />
                </div>

                <div class="form-group">
                    <label>Danh mục</label>
                    <select name="category" id="productCategory">
                        <% if (categories != null) {
                            for (Category cat : categories) { %>
                        <option value="<%= cat.getId() %>"><%= cat.getName() %></option>
                        <% } } else { %>
                        <option disabled selected>-- Chọn danh mục --</option>
                        <% } %>
                    </select>
                </div>

                <div class="form-group">
                    <label>Loại sản phẩm</label>
                    <select name="type" id="productType">
                        <option value="flower">Hoa tươi</option>
                        <option value="card">Thiệp chúc mừng</option>
                    </select>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                    <div class="form-group">
                        <label>Giá (VNĐ) <span style="color:red">*</span></label>
                        <input type="number" step="1000" name="price" id="productPrice" required placeholder="0" />
                    </div>
                    <div class="form-group">
                        <label>Kho <span style="color:red">*</span></label>
                        <input type="number" step="1" name="stock" id="productStock" required placeholder="0" />
                    </div>
                </div>

                <div class="form-group">
                    <label>URL Hình ảnh</label>
                    <input type="text" name="imageUrl" id="productImage" placeholder="https://..." />
                </div>

                <div class="form-group">
                    <label>Tình trạng</label>
                    <select name="isAvailable" id="productAvail">
                        <option value="true">Đang kinh doanh (Còn hàng)</option>
                        <option value="false">Ngừng kinh doanh (Hết hàng)</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Mô tả chi tiết</label>
                    <textarea name="description" id="productDesc" rows="4" placeholder="Nhập mô tả sản phẩm..."></textarea>
                </div>

                <button type="submit" class="submit-btn">
                    <i class="fas fa-save"></i> Lưu thông tin
                </button>
            </form>
        </div>
    </div>
</div>

<script>
    const modal = document.getElementById('productModal');

    function openForm(){
        document.getElementById('productForm').reset();
        document.getElementById('formTitle').innerText='Thêm sản phẩm mới';
        document.getElementById('formAction').value='add';

        // Show modal with animation
        modal.classList.add('show');
    }

    function closeForm(){
        modal.classList.remove('show');
    }

    function editProduct(el, id){
        let link = el;
        document.getElementById('formTitle').innerText='Cập nhật sản phẩm #' + id;
        document.getElementById('formAction').value='update';
        document.getElementById('productId').value = id;

        document.getElementById('productName').value = link.dataset.name;
        document.getElementById('productDesc').value = link.dataset.desc;
        document.getElementById('productPrice').value = link.dataset.price; // Đảm bảo format số đúng
        document.getElementById('productStock').value = link.dataset.stock;
        document.getElementById('productCategory').value = link.dataset.category;
        document.getElementById('productImage').value = link.dataset.image;
        document.getElementById('productType').value = link.dataset.type;
        document.getElementById('productAvail').value = link.dataset.available;

        modal.classList.add('show');
    }

    // Đóng modal khi click ra ngoài
    window.onclick = function(event){
        if(event.target === modal) closeForm();
    }
</script>

<% if (request.getAttribute("openModal") != null) { %>
<script>
    window.onload = function() {
        document.getElementById('productModal').classList.add('show');
    };
</script>
<% } %>

</body>
</html>