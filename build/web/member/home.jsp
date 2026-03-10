<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.User"%>
<%
  User u = (User) session.getAttribute("authUser");
  String successMsg = (String) session.getAttribute("successMessage");
  if (successMsg != null) session.removeAttribute("successMessage");
  
  String flashMsg = (String) session.getAttribute("MEMBER_FLASH");
  if (flashMsg != null) session.removeAttribute("MEMBER_FLASH");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Trang thành viên - Nông Sản Việt</title>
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
      max-width: 1100px;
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
      content: '🌾';
      position: absolute;
      right: 30px;
      top: 50%;
      transform: translateY(-50%);
      font-size: 80px;
      opacity: 0.2;
    }
    
    .header h1 {
      font-size: 32px;
      margin-bottom: 8px;
      font-weight: 800;
    }
    
    .header .welcome {
      font-size: 18px;
      opacity: 0.95;
    }
    
    .header .role-badge {
      display: inline-block;
      background: var(--accent-yellow);
      color: var(--primary-green-dark);
      padding: 6px 16px;
      border-radius: 50px;
      font-size: 13px;
      font-weight: 700;
      margin-top: 12px;
      text-transform: uppercase;
      letter-spacing: 1px;
    }
    
    .alert {
      padding: 16px 20px;
      border-radius: 14px;
      margin-bottom: 25px;
      font-size: 15px;
      display: flex;
      align-items: center;
      gap: 12px;
      animation: slideDown 0.4s ease;
    }
    
    @keyframes slideDown {
      from { opacity: 0; transform: translateY(-20px); }
      to { opacity: 1; transform: translateY(0); }
    }
    
    .alert-success {
      background: #dcfce7;
      color: #166534;
      border: 2px solid #bbf7d0;
    }
    
    .alert i {
      font-size: 20px;
    }
    
    .quick-actions {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 20px;
      margin-bottom: 30px;
    }
    
    .action-card {
      background: var(--white);
      padding: 25px;
      border-radius: 16px;
      box-shadow: var(--shadow);
      border: 2px solid transparent;
      transition: var(--transition);
      text-decoration: none;
      color: var(--text-dark);
      position: relative;
      overflow: hidden;
    }
    
    .action-card::before {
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
    
    .action-card:hover::before {
      transform: scaleX(1);
    }
    
    .action-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 30px rgba(0,0,0,0.15);
      border-color: var(--primary-green);
    }
    
    .action-icon {
      width: 60px;
      height: 60px;
      background: linear-gradient(135deg, rgba(44,95,45,0.1), rgba(255,217,61,0.1));
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      margin-bottom: 15px;
      transition: var(--transition);
    }
    
    .action-card:hover .action-icon {
      background: var(--primary-green);
      transform: scale(1.1);
    }
    
    .action-icon i {
      font-size: 28px;
      color: var(--primary-green);
      transition: var(--transition);
    }
    
    .action-card:hover .action-icon i {
      color: var(--white);
    }
    
    .action-card h3 {
      font-size: 18px;
      margin-bottom: 8px;
      color: var(--primary-green);
      font-weight: 700;
    }
    
    .action-card p {
      font-size: 14px;
      color: var(--text-light);
      line-height: 1.6;
    }
    
    .info-section {
      background: var(--white);
      padding: 30px;
      border-radius: 16px;
      box-shadow: var(--shadow);
      margin-bottom: 25px;
    }
    
    .info-section h2 {
      font-size: 22px;
      color: var(--primary-green);
      margin-bottom: 20px;
      font-weight: 700;
      display: flex;
      align-items: center;
      gap: 10px;
    }
    
    .info-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 20px;
    }
    
    .info-item {
      padding: 15px;
      background: var(--off-white);
      border-radius: 12px;
      border-left: 4px solid var(--primary-green);
    }
    
    .info-item label {
      display: block;
      font-size: 13px;
      color: var(--text-light);
      margin-bottom: 6px;
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }
    
    .info-item .value {
      font-size: 16px;
      color: var(--text-dark);
      font-weight: 600;
    }
    
    .footer-actions {
      display: flex;
      gap: 15px;
      flex-wrap: wrap;
      margin-top: 25px;
    }
    
    .btn {
      padding: 12px 24px;
      border-radius: 10px;
      text-decoration: none;
      font-weight: 600;
      font-size: 14px;
      transition: var(--transition);
      display: inline-flex;
      align-items: center;
      gap: 8px;
      border: 2px solid;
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
      border-color: var(--primary-green);
    }
    
    .btn-secondary:hover {
      background: var(--primary-green);
      color: var(--white);
    }
    
    @media (max-width: 768px) {
      .header h1 {
        font-size: 24px;
      }
      .quick-actions {
        grid-template-columns: 1fr;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="header">
    <h1>TRANG THÀNH VIÊN</h1>
    <div class="welcome">Xin chào, <strong><%= u != null ? u.getFullName() : "" %></strong></div>
    <span class="role-badge"><i class="fas fa-shield-alt"></i> <%= u != null ? u.getRole() : "" %></span>
  </div>

  <% if (successMsg != null) { %>
  <div class="alert alert-success">
    <i class="fas fa-check-circle"></i>
    <%= successMsg %>
  </div>
  <% } %>
  
  <% if (flashMsg != null) { %>
  <div class="alert alert-success">
    <i class="fas fa-check-circle"></i>
    <%= flashMsg %>
  </div>
  <% } %>

  <div class="quick-actions">
    <a href="<%=request.getContextPath()%>/member/profile" class="action-card">
      <div class="action-icon">
        <i class="fas fa-user-edit"></i>
      </div>
      <h3>Cập nhật hồ sơ</h3>
      <p>Chỉnh sửa thông tin cá nhân, email và các thông tin liên hệ</p>
    </a>

    <a href="<%=request.getContextPath()%>/member/change-password" class="action-card">
      <div class="action-icon">
        <i class="fas fa-key"></i>
      </div>
      <h3>Đổi mật khẩu</h3>
      <p>Cập nhật mật khẩu để bảo mật tài khoản của bạn</p>
    </a>

    <a href="<%=request.getContextPath()%>/member/orders" class="action-card">
      <div class="action-icon">
        <i class="fas fa-shopping-bag"></i>
      </div>
      <h3>Đơn hàng của tôi</h3>
      <p>Xem lịch sử và theo dõi trạng thái đơn hàng</p>
    </a>

    <a href="<%=request.getContextPath()%>/products" class="action-card">
      <div class="action-icon">
        <i class="fas fa-leaf"></i>
      </div>
      <h3>Mua sắm ngay</h3>
      <p>Khám phá các sản phẩm nông sản tươi ngon</p>
    </a>
  </div>

  <div class="info-section">
    <h2><i class="fas fa-info-circle"></i> Thông tin tài khoản</h2>
    <div class="info-grid">
      <div class="info-item">
        <label>Username</label>
        <div class="value"><%= u != null ? u.getUsername() : "" %></div>
      </div>
      <div class="info-item">
        <label>Họ và tên</label>
        <div class="value"><%= u != null ? u.getFullName() : "" %></div>
      </div>
      <div class="info-item">
        <label>Email</label>
        <div class="value"><%= u != null ? u.getEmail() : "" %></div>
      </div>
      <div class="info-item">
        <label>Vai trò</label>
        <div class="value"><%= u != null ? u.getRole() : "" %></div>
      </div>
      <div class="info-item">
        <label>Gói thành viên</label>
        <div class="value"><%= u != null ? u.getSubscriptionTierLabel() : "FREE" %></div>
      </div>
    </div>
  </div>

  <div class="footer-actions">
    <a href="<%=request.getContextPath()%>/subscription/plans" class="btn btn-primary">
      <i class="fas fa-crown"></i> Quản lý gói thành viên
    </a>
    <a href="<%=request.getContextPath()%>/home" class="btn btn-primary">
      <i class="fas fa-home"></i> Về trang chủ
    </a>
    <a href="<%=request.getContextPath()%>/cart" class="btn btn-secondary">
      <i class="fas fa-shopping-cart"></i> Giỏ hàng
    </a>
    <a href="<%=request.getContextPath()%>/logout" class="btn btn-secondary">
      <i class="fas fa-sign-out-alt"></i> Đăng xuất
    </a>
  </div>
</div>
</body>
</html>
