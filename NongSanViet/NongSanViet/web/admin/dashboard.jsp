<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.User"%>
<%
  User u = (User) session.getAttribute("authUser");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Dashboard - Nông Sản Việt</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    
    :root {
      --primary-green: #2c5f2d;
      --primary-green-light: #3a7b3a;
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
      padding: 30px 35px;
      border-radius: 20px;
      color: var(--white);
      margin-bottom: 30px;
      box-shadow: var(--shadow);
      position: relative;
      overflow: hidden;
    }
    
    .header::before {
      content: '⚙️';
      position: absolute;
      right: 30px;
      top: 50%;
      transform: translateY(-50%);
      font-size: 80px;
      opacity: 0.2;
      animation: rotate 10s linear infinite;
    }
    
    @keyframes rotate {
      from { transform: translateY(-50%) rotate(0deg); }
      to { transform: translateY(-50%) rotate(360deg); }
    }
    
    .header-content {
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 20px;
    }
    
    .header h1 {
      font-size: 32px;
      margin-bottom: 8px;
      font-weight: 800;
    }
    
    .header .welcome {
      font-size: 16px;
      opacity: 0.95;
    }
    
    .header-actions {
      display: flex;
      gap: 12px;
    }
    
    .btn {
      padding: 12px 20px;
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
    
    .btn-white {
      background: var(--white);
      color: var(--primary-green);
      border-color: var(--white);
    }
    
    .btn-white:hover {
      background: var(--accent-yellow);
      border-color: var(--accent-yellow);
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
    
    .stats-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 20px;
      margin-bottom: 30px;
    }
    
    .stat-card {
      background: var(--white);
      padding: 25px;
      border-radius: 16px;
      box-shadow: var(--shadow);
      border: 2px solid transparent;
      transition: var(--transition);
      position: relative;
      overflow: hidden;
    }
    
    .stat-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 4px;
      background: linear-gradient(90deg, var(--primary-green), var(--accent-yellow));
    }
    
    .stat-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 30px rgba(0,0,0,0.15);
      border-color: var(--primary-green);
    }
    
    .stat-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 15px;
    }
    
    .stat-label {
      font-size: 13px;
      color: var(--text-light);
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }
    
    .stat-icon {
      width: 50px;
      height: 50px;
      background: linear-gradient(135deg, rgba(44,95,45,0.1), rgba(255,217,61,0.1));
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      transition: var(--transition);
    }
    
    .stat-card:hover .stat-icon {
      background: var(--primary-green);
      transform: scale(1.1);
    }
    
    .stat-icon i {
      font-size: 24px;
      color: var(--primary-green);
      transition: var(--transition);
    }
    
    .stat-card:hover .stat-icon i {
      color: var(--white);
    }
    
    .stat-value {
      font-size: 36px;
      font-weight: 800;
      color: var(--primary-green);
      margin-bottom: 8px;
    }
    
    .stat-description {
      font-size: 13px;
      color: var(--text-light);
      line-height: 1.5;
    }
    
    .modules-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
      gap: 20px;
    }
    
    .module-card {
      background: var(--white);
      padding: 30px;
      border-radius: 16px;
      box-shadow: var(--shadow);
      border: 2px solid transparent;
      transition: var(--transition);
      text-decoration: none;
      color: var(--text-dark);
      position: relative;
      overflow: hidden;
    }
    
    .module-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 4px;
      background: linear-gradient(90deg, var(--primary-green), var(--accent-yellow));
      transform: scaleX(0);
      transition: var(--transition);
    }
    
    .module-card:hover::before {
      transform: scaleX(1);
    }
    
    .module-card:hover {
      transform: translateY(-8px);
      box-shadow: 0 15px 40px rgba(0,0,0,0.15);
      border-color: var(--primary-green);
    }
    
    .module-icon {
      width: 70px;
      height: 70px;
      background: linear-gradient(135deg, rgba(44,95,45,0.1), rgba(255,217,61,0.1));
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      margin-bottom: 20px;
      transition: var(--transition);
    }
    
    .module-card:hover .module-icon {
      background: var(--primary-green);
      transform: scale(1.1) rotate(5deg);
    }
    
    .module-icon i {
      font-size: 32px;
      color: var(--primary-green);
      transition: var(--transition);
    }
    
    .module-card:hover .module-icon i {
      color: var(--white);
    }
    
    .module-card h3 {
      font-size: 20px;
      color: var(--primary-green);
      margin-bottom: 12px;
      font-weight: 700;
    }
    
    .module-card p {
      font-size: 14px;
      color: var(--text-light);
      line-height: 1.6;
      margin-bottom: 15px;
    }
    
    .module-link {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      color: var(--primary-green);
      font-weight: 600;
      font-size: 14px;
      transition: var(--transition);
    }
    
    .module-card:hover .module-link {
      gap: 12px;
    }
    
    @media (max-width: 768px) {
      .header h1 {
        font-size: 24px;
      }
      .header-content {
        flex-direction: column;
        align-items: flex-start;
      }
      .stats-grid {
        grid-template-columns: 1fr;
      }
      .modules-grid {
        grid-template-columns: 1fr;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="header">
    <div class="header-content">
      <div>
        <h1><i class="fas fa-shield-alt"></i> ADMIN DASHBOARD</h1>
        <div class="welcome">
          Xin chào, <strong><%= u != null ? u.getFullName() : "" %></strong> 
          | Vai trò: <strong><%= u != null ? u.getRole() : "" %></strong>
        </div>
      </div>
      <div class="header-actions">
        <a href="<%=request.getContextPath()%>/home" class="btn btn-white">
          <i class="fas fa-home"></i> Trang chủ
        </a>
        <a href="<%=request.getContextPath()%>/logout" class="btn btn-danger">
          <i class="fas fa-sign-out-alt"></i> Đăng xuất
        </a>
      </div>
    </div>
  </div>

  <div class="stats-grid">
    <div class="stat-card">
      <div class="stat-header">
        <span class="stat-label">Sản phẩm</span>
        <div class="stat-icon">
          <i class="fas fa-box"></i>
        </div>
      </div>
      <div class="stat-value"><%=request.getAttribute("totalProducts")%></div>
      <div class="stat-description">Tổng số sản phẩm đang kinh doanh</div>
    </div>

    <div class="stat-card">
      <div class="stat-header">
        <span class="stat-label">Đơn hàng</span>
        <div class="stat-icon">
          <i class="fas fa-shopping-cart"></i>
        </div>
      </div>
      <div class="stat-value"><%=request.getAttribute("totalOrders")%></div>
      <div class="stat-description">Tổng số đơn hàng đã tạo</div>
    </div>

    <div class="stat-card">
      <div class="stat-header">
        <span class="stat-label">Thành viên</span>
        <div class="stat-icon">
          <i class="fas fa-users"></i>
        </div>
      </div>
      <div class="stat-value"><%=request.getAttribute("totalUsers")%></div>
      <div class="stat-description">Tổng số tài khoản khách hàng</div>
    </div>
  </div>

  <div class="modules-grid">
    <a href="<%=request.getContextPath()%>/admin/products" class="module-card">
      <div class="module-icon">
        <i class="fas fa-leaf"></i>
      </div>
      <h3>Quản lý sản phẩm</h3>
      <p>Thêm, sửa, xóa sản phẩm nông sản. Cập nhật giá bán, số lượng tồn kho và thông tin chi tiết.</p>
      <span class="module-link">
        Vào quản lý <i class="fas fa-arrow-right"></i>
      </span>
    </a>

    <a href="<%=request.getContextPath()%>/admin/members" class="module-card">
      <div class="module-icon">
        <i class="fas fa-user-friends"></i>
      </div>
      <h3>Quản lý thành viên</h3>
      <p>Xem danh sách thành viên, tìm kiếm thông tin và quản lý trạng thái tài khoản (khóa/mở).</p>
      <span class="module-link">
        Vào quản lý <i class="fas fa-arrow-right"></i>
      </span>
    </a>

    <a href="<%=request.getContextPath()%>/admin/orders" class="module-card">
      <div class="module-icon">
        <i class="fas fa-receipt"></i>
      </div>
      <h3>Quản lý đơn hàng</h3>
      <p>Theo dõi đơn hàng, cập nhật trạng thái xử lý và xem lịch sử mua hàng của khách.</p>
      <span class="module-link">
        Vào quản lý <i class="fas fa-arrow-right"></i>
      </span>
    </a>
  </div>
</div>
</body>
</html>
