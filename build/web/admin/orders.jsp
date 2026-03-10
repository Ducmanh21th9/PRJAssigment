<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="dao.OrderDAO"%>
<%
    @SuppressWarnings("unchecked")
    List<OrderDAO.OrderSummary> orders = (List<OrderDAO.OrderSummary>) request.getAttribute("orders");
    String flash = (String) session.getAttribute("ADMIN_FLASH");
    if (flash != null) session.removeAttribute("ADMIN_FLASH");
    String flashError = (String) session.getAttribute("ADMIN_FLASH_ERROR");
    if (flashError != null) session.removeAttribute("ADMIN_FLASH_ERROR");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Quản lý đơn hàng - Admin - Nông Sản Việt</title>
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
      max-width: 1200px;
      margin: 0 auto;
    }
    .header {
      background: linear-gradient(135deg, var(--primary-green), var(--primary-green-dark));
      padding: 22px 26px;
      border-radius: 18px;
      color: var(--white);
      margin-bottom: 20px;
      box-shadow: var(--shadow);
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 16px;
    }
    .header-left h1 {
      font-size: 24px;
      font-weight: 800;
      margin-bottom: 4px;
    }
    .header-left p {
      font-size: 13px;
      opacity: 0.9;
    }
    .breadcrumb {
      font-size: 12px;
      margin-top: 6px;
      opacity: 0.9;
    }
    .breadcrumb a {
      color: #fffbeb;
      text-decoration: none;
    }
    .header-actions a {
      padding: 10px 16px;
      border-radius: 999px;
      border: 2px solid #ffffff;
      color: var(--primary-green);
      background: #ffffff;
      font-size: 13px;
      font-weight: 600;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      transition: var(--transition);
    }
    .header-actions a:hover {
      background: var(--accent-yellow);
      border-color: var(--accent-yellow);
    }
    .badge {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      font-size: 11px;
      font-weight: 600;
      padding: 4px 10px;
      border-radius: 999px;
    }
    .badge-success { background: #dcfce7; color: #166534; }
    .badge-warning { background: #fef9c3; color: #854d0e; }
    .badge-info { background: #e0f2fe; color: #075985; }
    .badge-danger { background: #fee2e2; color: #991b1b; }
    .flash {
      margin-bottom: 16px;
      padding: 12px 16px;
      border-radius: 14px;
      font-size: 13px;
      display: flex;
      align-items: center;
      gap: 10px;
    }
    .flash-success {
      background: #dcfce7;
      color: #166534;
      border: 2px solid #bbf7d0;
    }
    .flash-error {
      background: #fee2e2;
      color: #991b1b;
      border: 2px solid #fecaca;
    }
    .card {
      background: var(--white);
      border-radius: 18px;
      box-shadow: var(--shadow);
      padding: 20px 22px;
    }
    .card-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 14px;
      gap: 10px;
    }
    .card-header h2 {
      font-size: 18px;
      color: var(--primary-green);
      font-weight: 700;
      display: flex;
      align-items: center;
      gap: 8px;
    }
    .search-box input {
      padding: 8px 12px;
      border-radius: 999px;
      border: 1px solid var(--gray-light);
      font-size: 13px;
      min-width: 220px;
    }
    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 10px;
      font-size: 13px;
    }
    th, td {
      padding: 10px 8px;
      text-align: left;
      border-bottom: 1px solid #e5e7eb;
    }
    th {
      background: #f9fafb;
      font-size: 12px;
      text-transform: uppercase;
      letter-spacing: 0.05em;
      color: #6b7280;
    }
    tr:hover td {
      background: #f9fafb;
    }
    .status-select {
      padding: 6px 8px;
      border-radius: 999px;
      border: 1px solid #d1d5db;
      font-size: 12px;
    }
    .btn-sm {
      padding: 6px 10px;
      border-radius: 999px;
      border: 1px solid var(--primary-green);
      background: var(--primary-green);
      color: #ffffff;
      font-size: 12px;
      font-weight: 600;
      cursor: pointer;
      transition: var(--transition);
    }
    .btn-sm:hover {
      background: var(--primary-green-dark);
    }
    .empty-state {
      text-align: center;
      padding: 40px 20px;
      color: #6b7280;
    }
    .empty-state h3 {
      font-size: 18px;
      margin-bottom: 6px;
      color: var(--primary-green);
    }
    .empty-state p {
      font-size: 13px;
    }
    @media (max-width: 768px) {
      .header { flex-direction: column; align-items: flex-start; }
      .card-header { flex-direction: column; align-items: flex-start; }
      .search-box input { width: 100%; }
      table { font-size: 12px; }
      th, td { padding: 8px 6px; }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="header">
    <div class="header-left">
      <h1><i class="fas fa-receipt"></i> Quản lý đơn hàng</h1>
      <p>Theo dõi, cập nhật trạng thái và kiểm soát các đơn hàng trong hệ thống.</p>
      <div class="breadcrumb">
        <a href="<%=request.getContextPath()%>/admin/dashboard">Admin Dashboard</a> › Đơn hàng
      </div>
    </div>
    <div class="header-actions">
      <a href="<%=request.getContextPath()%>/admin/dashboard">
        <i class="fas fa-arrow-left"></i> Quay lại Dashboard
      </a>
    </div>
  </div>

  <% if (flash != null) { %>
  <div class="flash flash-success">
    <i class="fas fa-check-circle"></i>
    <span><%= flash %></span>
  </div>
  <% } %>
  <% if (flashError != null) { %>
  <div class="flash flash-error">
    <i class="fas fa-exclamation-triangle"></i>
    <span><%= flashError %></span>
  </div>
  <% } %>

  <div class="card">
    <div class="card-header">
      <h2><i class="fas fa-list"></i> Danh sách đơn hàng</h2>
      <div class="search-box">
        <input type="text" id="searchInput" placeholder="Tìm theo mã đơn, tên khách, SĐT...">
      </div>
    </div>

    <% if (orders == null || orders.isEmpty()) { %>
      <div class="empty-state">
        <h3>📦 Chưa có đơn hàng nào</h3>
        <p>Hãy thử tạo đơn hàng bằng cách đặt hàng trên giao diện khách hàng, sau đó quay lại trang này.</p>
      </div>
    <% } else { %>
      <table id="ordersTable">
        <thead>
        <tr>
          <th>Mã đơn</th>
          <th>Khách hàng</th>
          <th>Số điện thoại</th>
          <th>Tổng tiền</th>
          <th>Trạng thái</th>
          <th>Thao tác</th>
        </tr>
        </thead>
        <tbody>
        <% for (OrderDAO.OrderSummary o : orders) {
             String status = o.getStatus() == null ? "" : o.getStatus().trim();
             String badgeClass;
             String statusLabel;
             if ("COMPLETED".equalsIgnoreCase(status)) {
                 badgeClass = "badge-success";
                 statusLabel = "Hoàn thành";
             } else if ("PROCESSING".equalsIgnoreCase(status)) {
                 badgeClass = "badge-info";
                 statusLabel = "Đang xử lý";
             } else if ("CANCELLED".equalsIgnoreCase(status)) {
                 badgeClass = "badge-danger";
                 statusLabel = "Đã hủy";
             } else {
                 badgeClass = "badge-warning";
                 statusLabel = "Chờ xử lý";
                 status = "PENDING";
             }
        %>
        <tr>
          <td>#<%= o.getOrderId() %></td>
          <td><%= o.getCustomerName() %></td>
          <td><%= o.getPhone() %></td>
          <td><%= String.format("%,.0f", o.getTotal()) %>₫</td>
          <td>
            <span class="badge <%= badgeClass %>">
              <i class="fas fa-circle"></i> <%= statusLabel %>
            </span>
          </td>
          <td>
            <form method="post" action="<%=request.getContextPath()%>/admin/orders" style="display:inline-flex; gap:6px; align-items:center;">
              <input type="hidden" name="orderId" value="<%= o.getOrderId() %>"/>
              <select name="status" class="status-select">
                <option value="PENDING" <%= "PENDING".equalsIgnoreCase(status) ? "selected" : "" %>>Chờ xử lý</option>
                <option value="PROCESSING" <%= "PROCESSING".equalsIgnoreCase(status) ? "selected" : "" %>>Đang xử lý</option>
                <option value="COMPLETED" <%= "COMPLETED".equalsIgnoreCase(status) ? "selected" : "" %>>Hoàn thành</option>
                <option value="CANCELLED" <%= "CANCELLED".equalsIgnoreCase(status) ? "selected" : "" %>>Hủy</option>
              </select>
              <button type="submit" class="btn-sm">
                <i class="fas fa-save"></i> Lưu
              </button>
            </form>
          </td>
        </tr>
        <% } %>
        </tbody>
      </table>
    <% } %>
  </div>
</div>

<script>
  const searchInput = document.getElementById('searchInput');
  const table = document.getElementById('ordersTable');
  if (searchInput && table) {
    searchInput.addEventListener('input', function () {
      const term = this.value.toLowerCase();
      const rows = table.querySelectorAll('tbody tr');
      rows.forEach(row => {
        const text = row.innerText.toLowerCase();
        row.style.display = text.includes(term) ? '' : 'none';
      });
    });
  }
</script>
</body>
</html>

