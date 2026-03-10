<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.User"%>
<%
  List<User> users = (List<User>) request.getAttribute("users");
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
  <title>Quản lý thành viên - Admin</title>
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
      padding: 8px 14px;
      font-size: 13px;
    }
    
    .btn-danger:hover {
      background: #ef4444;
      color: var(--white);
    }
    
    .btn-success {
      background: #dcfce7;
      color: #166534;
      border-color: #bbf7d0;
      padding: 8px 14px;
      font-size: 13px;
    }
    
    .btn-success:hover {
      background: var(--primary-green);
      color: var(--white);
    }
    
    .alert {
      padding: 14px 18px;
      border-radius: 12px;
      margin-bottom: 20px;
      font-size: 14px;
      display: flex;
      align-items: center;
      gap: 10px;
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
    
    .search-filter {
      display: flex;
      gap: 15px;
      margin-bottom: 20px;
      flex-wrap: wrap;
    }
    
    .search-box {
      flex: 1;
      min-width: 250px;
      position: relative;
    }
    
    .search-box input {
      width: 100%;
      padding: 12px 15px 12px 45px;
      border: 2px solid var(--gray-light);
      border-radius: 12px;
      font-size: 14px;
    }
    
    .search-box i {
      position: absolute;
      left: 15px;
      top: 50%;
      transform: translateY(-50%);
      color: var(--text-light);
    }
    
    .filter-select {
      padding: 12px 15px;
      border: 2px solid var(--gray-light);
      border-radius: 12px;
      font-size: 14px;
      cursor: pointer;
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
    
    .user-info {
      display: flex;
      align-items: center;
      gap: 12px;
    }
    
    .user-avatar {
      width: 40px;
      height: 40px;
      background: linear-gradient(135deg, var(--primary-green), var(--accent-yellow));
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      color: var(--white);
      font-weight: 700;
      font-size: 16px;
    }
    
    .user-details {
      flex: 1;
    }
    
    .user-name {
      font-weight: 600;
      color: var(--text-dark);
    }
    
    .user-email {
      font-size: 12px;
      color: var(--text-light);
    }
    
    .badge {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 5px 12px;
      border-radius: 50px;
      font-size: 11px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }
    
    .badge-admin {
      background: #fef3c7;
      color: #92400e;
      border: 2px solid #fde68a;
    }
    
    .badge-member {
      background: #dbeafe;
      color: #1e40af;
      border: 2px solid #bfdbfe;
    }
    
    .badge-active {
      background: #dcfce7;
      color: #166534;
      border: 2px solid #bbf7d0;
    }
    
    .badge-inactive {
      background: #fee2e2;
      color: #991b1b;
      border: 2px solid #fecaca;
    }
    
    .stats {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 15px;
      margin-bottom: 25px;
    }
    
    .stat-box {
      background: var(--white);
      padding: 20px;
      border-radius: 12px;
      box-shadow: var(--shadow);
      border-left: 4px solid var(--primary-green);
    }
    
    .stat-label {
      font-size: 12px;
      color: var(--text-light);
      font-weight: 600;
      text-transform: uppercase;
      margin-bottom: 8px;
    }
    
    .stat-value {
      font-size: 28px;
      font-weight: 800;
      color: var(--primary-green);
    }
  </style>
</head>
<body>
<div class="container">
  <div class="breadcrumb">
    <a href="<%=request.getContextPath()%>/admin/dashboard">
      <i class="fas fa-home"></i> Dashboard
    </a>
    <span> / Quản lý thành viên</span>
  </div>

  <div class="page-header">
    <h1>
      <i class="fas fa-user-friends"></i> Quản lý thành viên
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

  <div class="stats">
    <div class="stat-box">
      <div class="stat-label">Tổng thành viên</div>
      <div class="stat-value"><%= users != null ? users.size() : 0 %></div>
    </div>
    <div class="stat-box">
      <div class="stat-label">Đang hoạt động</div>
      <div class="stat-value">
        <%= users != null ? users.stream().filter(u -> u.isActive()).count() : 0 %>
      </div>
    </div>
    <div class="stat-box">
      <div class="stat-label">Đã khóa</div>
      <div class="stat-value">
        <%= users != null ? users.stream().filter(u -> !u.isActive()).count() : 0 %>
      </div>
    </div>
  </div>

  <div class="card">
    <div class="card-header">
      <h2>Danh sách thành viên</h2>
      <p>Quản lý tài khoản người dùng và phân quyền truy cập</p>
    </div>

    <div class="search-filter">
      <div class="search-box">
        <i class="fas fa-search"></i>
        <input type="text" id="searchInput" placeholder="Tìm kiếm theo tên, email, username..." onkeyup="searchUsers()">
      </div>
      <select class="filter-select" id="roleFilter" onchange="filterByRole()">
        <option value="">Tất cả vai trò</option>
        <option value="ADMIN">Admin</option>
        <option value="MEMBER">Member</option>
      </select>
      <select class="filter-select" id="statusFilter" onchange="filterByStatus()">
        <option value="">Tất cả trạng thái</option>
        <option value="active">Đang hoạt động</option>
        <option value="inactive">Đã khóa</option>
      </select>
    </div>

    <table id="usersTable">
      <thead>
        <tr>
          <th>ID</th>
          <th>Thành viên</th>
          <th>Username</th>
          <th>Vai trò</th>
          <th>Trạng thái</th>
          <th>Thao tác</th>
        </tr>
      </thead>
      <tbody>
        <% if (users == null || users.isEmpty()) { %>
          <tr>
            <td colspan="6" style="text-align: center; padding: 40px; color: var(--text-light);">
              <i class="fas fa-users" style="font-size: 48px; opacity: 0.3; display: block; margin-bottom: 15px;"></i>
              Chưa có thành viên nào
            </td>
          </tr>
        <% } else {
             for (User u : users) {
               boolean active = u.isActive();
               String initials = u.getFullName() != null && !u.getFullName().isEmpty() 
                   ? u.getFullName().substring(0, 1).toUpperCase() 
                   : "U";
        %>
          <tr data-role="<%=u.getRole()%>" data-status="<%=active ? "active" : "inactive"%>">
            <td>#<%=u.getUserId()%></td>
            <td>
              <div class="user-info">
                <div class="user-avatar"><%=initials%></div>
                <div class="user-details">
                  <div class="user-name"><%=u.getFullName()%></div>
                  <div class="user-email"><%=u.getEmail()%></div>
                </div>
              </div>
            </td>
            <td><%=u.getUsername()%></td>
            <td>
              <span class="badge badge-<%=u.getRole().toLowerCase()%>">
                <i class="fas fa-<%=u.getRole().equals("ADMIN") ? "shield-alt" : "user"%>"></i>
                <%=u.getRole()%>
              </span>
            </td>
            <td>
              <span class="badge badge-<%=active ? "active" : "inactive"%>">
                <i class="fas fa-<%=active ? "check-circle" : "times-circle"%>"></i>
                <%=active ? "Hoạt động" : "Đã khóa"%>
              </span>
            </td>
            <td>
              <form method="post" action="<%=request.getContextPath()%>/admin/members" style="display:inline;">
                <input type="hidden" name="userId" value="<%=u.getUserId()%>"/>
                <input type="hidden" name="active" value="<%=!active%>"/>
                <button type="submit" class="btn btn-<%=active ? "danger" : "success"%>"
                        onclick="return confirm('<%=active ? "Khóa" : "Mở khóa"%> tài khoản này?');">
                  <i class="fas fa-<%=active ? "lock" : "unlock"%>"></i>
                  <%=active ? "Khóa" : "Mở khóa"%>
                </button>
              </form>
            </td>
          </tr>
        <% } } %>
      </tbody>
    </table>
  </div>
</div>

<script>
  function searchUsers() {
    const input = document.getElementById('searchInput');
    const filter = input.value.toLowerCase();
    const table = document.getElementById('usersTable');
    const rows = table.getElementsByTagName('tr');
    
    for (let i = 1; i < rows.length; i++) {
      const cells = rows[i].getElementsByTagName('td');
      if (cells.length > 0) {
        const text = rows[i].textContent.toLowerCase();
        rows[i].style.display = text.indexOf(filter) > -1 ? '' : 'none';
      }
    }
  }
  
  function filterByRole() {
    const select = document.getElementById('roleFilter');
    const filter = select.value;
    const rows = document.querySelectorAll('#usersTable tbody tr');
    
    rows.forEach(row => {
      if (!filter || row.dataset.role === filter) {
        row.style.display = '';
      } else {
        row.style.display = 'none';
      }
    });
  }
  
  function filterByStatus() {
    const select = document.getElementById('statusFilter');
    const filter = select.value;
    const rows = document.querySelectorAll('#usersTable tbody tr');
    
    rows.forEach(row => {
      if (!filter || row.dataset.status === filter) {
        row.style.display = '';
      } else {
        row.style.display = 'none';
      }
    });
  }
</script>
</body>
</html>
