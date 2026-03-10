<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.Product"%>
<%
  List<Product> products = (List<Product>) request.getAttribute("products");
  Product edit = (Product) request.getAttribute("editProduct");
  String flash = (String) session.getAttribute("ADMIN_FLASH");
  String flashErr = (String) session.getAttribute("ADMIN_FLASH_ERROR");
  if (flash != null) session.removeAttribute("ADMIN_FLASH");
  if (flashErr != null) session.removeAttribute("ADMIN_FLASH_ERROR");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Quản lý sản phẩm - Admin</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    
    :root {
      --primary-green: #2c5f2d;
      --primary-green-dark: #1a3b1a;
      --accent-yellow: #ffd93d;
      --text-dark: #333333;
      --text-light: #666666;
      --white: #ffffff;
      --off-white: #faf7f2;
      --gray-light: #e0e0e0;
      --red: #ff4444;
      --shadow: 0 5px 20px rgba(0,0,0,0.1);
      --transition: all 0.3s ease;
    }
    
    body {
      font-family: 'Inter', sans-serif;
      background: linear-gradient(135deg, var(--off-white), #e8f5e9);
      min-height: 100vh;
      padding: 20px;
    }
    
    .container {
      max-width: 1300px;
      margin: 0 auto;
    }
    
    .breadcrumb {
      margin-bottom: 15px;
      font-size: 14px;
      color: var(--text-light);
    }
    
    .breadcrumb a {
      color: var(--primary-green);
      text-decoration: none;
      font-weight: 600;
    }
    
    .breadcrumb a:hover {
      text-decoration: underline;
    }
    
    .page-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 25px;
      flex-wrap: wrap;
      gap: 15px;
    }
    
    .page-header h1 {
      font-size: 28px;
      color: var(--primary-green);
      font-weight: 800;
      display: flex;
      align-items: center;
      gap: 12px;
    }
    
    .btn {
      padding: 10px 18px;
      border-radius: 10px;
      text-decoration: none;
      font-weight: 600;
      font-size: 14px;
      transition: var(--transition);
      display: inline-flex;
      align-items: center;
      gap: 8px;
      border: 2px solid;
      cursor: pointer;
      background: var(--white);
    }
    
    .btn-primary {
      background: var(--primary-green);
      color: var(--white);
      border-color: var(--primary-green);
    }
    
    .btn-primary:hover {
      background: var(--primary-green-dark);
      transform: translateY(-2px);
      box-shadow: 0 5px 15px rgba(44,95,45,0.3);
    }
    
    .btn-secondary {
      background: var(--white);
      color: var(--primary-green);
      border-color: var(--gray-light);
    }
    
    .btn-secondary:hover {
      border-color: var(--primary-green);
    }
    
    .btn-danger {
      background: #fee2e2;
      color: #991b1b;
      border-color: #fecaca;
    }
    
    .btn-danger:hover {
      background: #ef4444;
      color: var(--white);
      border-color: #ef4444;
    }
    
    .alert {
      padding: 14px 18px;
      border-radius: 12px;
      margin-bottom: 20px;
      font-size: 14px;
      display: flex;
      align-items: center;
      gap: 10px;
      animation: slideDown 0.3s ease;
    }
    
    @keyframes slideDown {
      from { opacity: 0; transform: translateY(-10px); }
      to { opacity: 1; transform: translateY(0); }
    }
    
    .alert-success {
      background: #dcfce7;
      color: #166534;
      border: 2px solid #bbf7d0;
    }
    
    .alert-error {
      background: #fee2e2;
      color: #991b1b;
      border: 2px solid #fecaca;
    }
    
    .layout {
      display: grid;
      grid-template-columns: 2fr 1fr;
      gap: 25px;
    }
    
    .card {
      background: var(--white);
      border-radius: 16px;
      padding: 25px;
      box-shadow: var(--shadow);
    }
    
    .card-header {
      margin-bottom: 20px;
      padding-bottom: 15px;
      border-bottom: 2px solid var(--off-white);
    }
    
    .card-header h2 {
      font-size: 20px;
      color: var(--primary-green);
      font-weight: 700;
      margin-bottom: 8px;
    }
    
    .card-header p {
      font-size: 13px;
      color: var(--text-light);
      line-height: 1.6;
    }
    
    .search-box {
      margin-bottom: 20px;
    }
    
    .search-box input {
      width: 100%;
      padding: 12px 15px 12px 45px;
      border: 2px solid var(--gray-light);
      border-radius: 12px;
      font-size: 14px;
      transition: var(--transition);
    }
    
    .search-box {
      position: relative;
    }
    
    .search-box i {
      position: absolute;
      left: 15px;
      top: 50%;
      transform: translateY(-50%);
      color: var(--text-light);
      font-size: 16px;
    }
    
    .search-box input:focus {
      outline: none;
      border-color: var(--primary-green);
      box-shadow: 0 0 0 3px rgba(44, 95, 45, 0.1);
    }
    
    table {
      width: 100%;
      border-collapse: collapse;
      font-size: 13px;
    }
    
    th, td {
      padding: 12px 10px;
      text-align: left;
      border-bottom: 1px solid var(--off-white);
    }
    
    th {
      background: var(--off-white);
      color: var(--text-light);
      font-weight: 700;
      font-size: 12px;
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }
    
    tr:hover td {
      background: var(--off-white);
    }
    
    .product-name {
      font-weight: 600;
      color: var(--text-dark);
    }
    
    .badge {
      display: inline-block;
      padding: 4px 10px;
      border-radius: 50px;
      font-size: 11px;
      font-weight: 600;
      background: #dbeafe;
      color: #1e40af;
      margin-top: 4px;
    }
    
    .form-group {
      margin-bottom: 18px;
    }
    
    label {
      display: block;
      margin-bottom: 6px;
      font-size: 13px;
      font-weight: 600;
      color: var(--text-dark);
    }
    
    input, textarea {
      width: 100%;
      padding: 12px 14px;
      border: 2px solid var(--gray-light);
      border-radius: 10px;
      font-size: 14px;
      transition: var(--transition);
      font-family: inherit;
    }
    
    input:focus, textarea:focus {
      outline: none;
      border-color: var(--primary-green);
      box-shadow: 0 0 0 3px rgba(44, 95, 45, 0.1);
    }
    
    .form-actions {
      display: flex;
      gap: 10px;
      margin-top: 20px;
    }
    
    .empty-state {
      text-align: center;
      padding: 40px 20px;
      color: var(--text-light);
    }
    
    .empty-state i {
      font-size: 60px;
      margin-bottom: 15px;
      opacity: 0.3;
    }
    
    @media (max-width: 1024px) {
      .layout {
        grid-template-columns: 1fr;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="breadcrumb">
    <a href="<%=request.getContextPath()%>/admin/dashboard">
      <i class="fas fa-home"></i> Dashboard
    </a>
    <span> / Quản lý sản phẩm</span>
  </div>

  <div class="page-header">
    <h1>
      <i class="fas fa-leaf"></i> Quản lý sản phẩm
    </h1>
    <a href="<%=request.getContextPath()%>/home" class="btn btn-secondary">
      <i class="fas fa-store"></i> Xem trang bán hàng
    </a>
  </div>

  <% if (flash != null) { %>
  <div class="alert alert-success">
    <i class="fas fa-check-circle"></i>
    <%= flash %>
  </div>
  <% } %>
  
  <% if (flashErr != null) { %>
  <div class="alert alert-error">
    <i class="fas fa-exclamation-circle"></i>
    <%= flashErr %>
  </div>
  <% } %>

  <div class="layout">
    <div class="card">
      <div class="card-header">
        <h2>Danh sách sản phẩm</h2>
        <p>Xem và quản lý tất cả sản phẩm nông sản đang kinh doanh</p>
      </div>

      <div class="search-box">
        <i class="fas fa-search"></i>
        <input type="text" id="searchInput" placeholder="Tìm kiếm sản phẩm theo tên..." onkeyup="searchProducts()">
      </div>

      <table id="productsTable">
        <thead>
          <tr>
            <th>ID</th>
            <th>Tên sản phẩm</th>
            <th>Giá (VNĐ/kg)</th>
            <th>Tồn kho</th>
            <th>Thu hoạch</th>
            <th>Thao tác</th>
          </tr>
        </thead>
        <tbody>
          <% if (products == null || products.isEmpty()) { %>
            <tr>
              <td colspan="6">
                <div class="empty-state">
                  <i class="fas fa-box-open"></i>
                  <p>Chưa có sản phẩm nào. Hãy thêm sản phẩm mới!</p>
                </div>
              </td>
            </tr>
          <% } else {
               for (Product p : products) { %>
            <tr>
              <td>#<%=p.getId()%></td>
              <td>
                <div class="product-name"><%=p.getName()%></div>
                <span class="badge"><%=p.getFormattedQuantityKg()%> kg</span>
              </td>
              <td><%=p.getFormattedPricePerKg()%></td>
              <td><%=p.getQuantityKg()%> kg</td>
              <td><%=p.getFormattedHarvestDate()%></td>
              <td>
                <a href="<%=request.getContextPath()%>/admin/products?editId=<%=p.getId()%>" class="btn btn-secondary" style="padding: 6px 12px; font-size: 12px;">
                  <i class="fas fa-edit"></i> Sửa
                </a>
                <form method="post" action="<%=request.getContextPath()%>/admin/products" style="display:inline" 
                      onsubmit="return confirm('⚠️ Bạn chắc chắn muốn xóa sản phẩm này?');">
                  <input type="hidden" name="action" value="delete"/>
                  <input type="hidden" name="id" value="<%=p.getId()%>"/>
                  <button type="submit" class="btn btn-danger" style="padding: 6px 12px; font-size: 12px;">
                    <i class="fas fa-trash"></i> Xóa
                  </button>
                </form>
              </td>
            </tr>
          <% } } %>
        </tbody>
      </table>
    </div>

    <div class="card">
      <div class="card-header">
        <h2><%= edit != null ? "Cập nhật sản phẩm" : "Thêm sản phẩm mới" %></h2>
        <p>Nhập thông tin chi tiết cho sản phẩm nông sản</p>
      </div>

      <form method="post" action="<%=request.getContextPath()%>/admin/products">
        <input type="hidden" name="action" value="<%= edit != null ? "update" : "create" %>"/>
        <% if (edit != null) { %>
          <input type="hidden" name="id" value="<%=edit.getId()%>"/>
        <% } %>

        <div class="form-group">
          <label><i class="fas fa-tag"></i> Tên sản phẩm</label>
          <input name="name" required placeholder="VD: Gạo ST25"
                 value="<%= edit != null ? edit.getName() : "" %>"/>
        </div>

        <div class="form-group">
          <label><i class="fas fa-dollar-sign"></i> Giá (VNĐ/kg)</label>
          <input name="price" type="number" step="1000" min="0" required placeholder="VD: 50000"
                 value="<%= edit != null ? edit.getPrice() : 0 %>"/>
        </div>

        <div class="form-group">
          <label><i class="fas fa-boxes"></i> Tồn kho (kg)</label>
          <input name="quantityKg" type="number" step="0.1" min="0" required placeholder="VD: 100"
                 value="<%= edit != null ? edit.getQuantityKg() : 0 %>"/>
        </div>

        <div class="form-group">
          <label><i class="fas fa-calendar"></i> Ngày thu hoạch</label>
          <input name="harvestDate" type="date"
                 value="<%= edit != null && edit.getHarvestDate() != null ? edit.getHarvestDate().toString() : "" %>"/>
        </div>

        <div class="form-actions">
          <% if (edit != null) { %>
            <a href="<%=request.getContextPath()%>/admin/products" class="btn btn-secondary">
              <i class="fas fa-times"></i> Hủy
            </a>
          <% } %>
          <button type="submit" class="btn btn-primary">
            <i class="fas fa-<%= edit != null ? "save" : "plus" %>"></i>
            <%= edit != null ? "Lưu thay đổi" : "Thêm sản phẩm" %>
          </button>
        </div>
      </form>
    </div>
  </div>
</div>

<script>
  function searchProducts() {
    const input = document.getElementById('searchInput');
    const filter = input.value.toLowerCase();
    const table = document.getElementById('productsTable');
    const rows = table.getElementsByTagName('tr');
    
    for (let i = 1; i < rows.length; i++) {
      const nameCell = rows[i].getElementsByTagName('td')[1];
      if (nameCell) {
        const textValue = nameCell.textContent || nameCell.innerText;
        if (textValue.toLowerCase().indexOf(filter) > -1) {
          rows[i].style.display = '';
        } else {
          rows[i].style.display = 'none';
        }
      }
    }
  }
</script>
</body>
</html>
