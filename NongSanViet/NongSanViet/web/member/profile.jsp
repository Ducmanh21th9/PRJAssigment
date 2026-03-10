<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.User"%>
<%
  User u = (User) session.getAttribute("authUser");
  String flash = (String) session.getAttribute("MEMBER_FLASH");
  if (flash != null) session.removeAttribute("MEMBER_FLASH");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Hồ sơ cá nhân - Nông Sản Việt</title>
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
      max-width: 800px;
      margin: 0 auto;
    }
    
    .back-link {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      color: var(--primary-green);
      text-decoration: none;
      font-weight: 600;
      margin-bottom: 20px;
      font-size: 14px;
      transition: var(--transition);
    }
    
    .back-link:hover {
      gap: 12px;
      color: var(--primary-green-dark);
    }
    
    .card {
      background: var(--white);
      border-radius: 20px;
      padding: 35px;
      box-shadow: var(--shadow);
      margin-bottom: 25px;
    }
    
    .card-header {
      margin-bottom: 25px;
      padding-bottom: 20px;
      border-bottom: 2px solid var(--off-white);
    }
    
    .card-header h2 {
      font-size: 26px;
      color: var(--primary-green);
      margin-bottom: 8px;
      font-weight: 800;
      display: flex;
      align-items: center;
      gap: 12px;
    }
    
    .card-header p {
      color: var(--text-light);
      font-size: 14px;
      line-height: 1.6;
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
    
    .alert-error {
      background: #fee2e2;
      color: #991b1b;
      border: 2px solid #fecaca;
    }
    
    .alert-success {
      background: #dcfce7;
      color: #166534;
      border: 2px solid #bbf7d0;
    }
    
    .form-row {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 20px;
      margin-bottom: 20px;
    }
    
    .form-group {
      margin-bottom: 20px;
    }
    
    label {
      display: block;
      margin-bottom: 8px;
      font-size: 14px;
      font-weight: 600;
      color: var(--text-dark);
    }
    
    .input-wrapper {
      position: relative;
    }
    
    .input-wrapper i {
      position: absolute;
      left: 15px;
      top: 50%;
      transform: translateY(-50%);
      color: var(--text-light);
      font-size: 16px;
    }
    
    input {
      width: 100%;
      padding: 13px 13px 13px 45px;
      border: 2px solid var(--gray-light);
      border-radius: 12px;
      font-size: 14px;
      transition: var(--transition);
      font-family: inherit;
    }
    
    input:focus {
      outline: none;
      border-color: var(--primary-green);
      box-shadow: 0 0 0 3px rgba(44, 95, 45, 0.1);
    }
    
    input:disabled {
      background: var(--off-white);
      color: var(--text-light);
      cursor: not-allowed;
    }
    
    button {
      padding: 14px 28px;
      border: none;
      border-radius: 12px;
      font-size: 15px;
      font-weight: 700;
      cursor: pointer;
      transition: var(--transition);
      display: inline-flex;
      align-items: center;
      gap: 8px;
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }
    
    .btn-primary {
      background: linear-gradient(135deg, var(--primary-green), var(--primary-green-dark));
      color: var(--white);
    }
    
    .btn-primary:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 20px rgba(44, 95, 45, 0.3);
    }
    
    .btn-danger {
      background: linear-gradient(135deg, var(--red), #cc0000);
      color: var(--white);
    }
    
    .btn-danger:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 20px rgba(255, 68, 68, 0.3);
    }
    
    .danger-zone {
      background: #fef2f2;
      border: 2px solid #fecaca;
      border-radius: 16px;
      padding: 25px;
      margin-top: 30px;
    }
    
    .danger-zone h3 {
      color: var(--red);
      font-size: 18px;
      margin-bottom: 10px;
      display: flex;
      align-items: center;
      gap: 10px;
    }
    
    .danger-zone p {
      color: #991b1b;
      font-size: 14px;
      line-height: 1.6;
      margin-bottom: 15px;
    }
    
    @media (max-width: 768px) {
      .card {
        padding: 25px 20px;
      }
      .form-row {
        grid-template-columns: 1fr;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <a href="<%=request.getContextPath()%>/member/home" class="back-link">
    <i class="fas fa-arrow-left"></i> Về trang thành viên
  </a>

  <div class="card">
    <div class="card-header">
      <h2><i class="fas fa-user-circle"></i> Hồ sơ cá nhân</h2>
      <p>Cập nhật thông tin hiển thị khi bạn mua hàng trên Nông Sản Việt.</p>
    </div>

    <%
      String err = (String) request.getAttribute("error");
      if (err != null) {
    %>
    <div class="alert alert-error">
      <i class="fas fa-exclamation-circle"></i>
      <%= err %>
    </div>
    <% } %>

    <% if (flash != null) { %>
    <div class="alert alert-success">
      <i class="fas fa-check-circle"></i>
      <%= flash %>
    </div>
    <% } %>

    <form method="post" action="<%=request.getContextPath()%>/member/profile">
      <div class="form-row">
        <div class="form-group">
          <label>Username</label>
          <div class="input-wrapper">
            <i class="fas fa-user"></i>
            <input value="<%=u != null ? u.getUsername() : ""%>" disabled />
          </div>
        </div>
        <div class="form-group">
          <label>Vai trò</label>
          <div class="input-wrapper">
            <i class="fas fa-shield-alt"></i>
            <input value="<%=u != null ? u.getRole() : ""%>" disabled />
          </div>
        </div>
      </div>

      <div class="form-row">
        <%
          String fullNameVal = (u != null && u.getFullName() != null) ? u.getFullName() : "";
          String emailVal    = (u != null && u.getEmail() != null) ? u.getEmail() : "";
        %>
        <div class="form-group">
          <label>Họ và tên</label>
          <div class="input-wrapper">
            <i class="fas fa-id-card"></i>
            <input name="fullName" required value="<%= fullNameVal %>"/>
          </div>
        </div>
        <div class="form-group">
          <label>Email</label>
          <div class="input-wrapper">
            <i class="fas fa-envelope"></i>
            <input type="email" name="email" required value="<%= emailVal %>"/>
          </div>
        </div>
      </div>

      <button type="submit" class="btn-primary">
        <i class="fas fa-save"></i> Lưu thay đổi
      </button>
    </form>

    <div class="danger-zone">
      <h3><i class="fas fa-exclamation-triangle"></i> Đóng tài khoản</h3>
      <p>
        Nếu bạn không còn sử dụng, bạn có thể đóng tài khoản này. 
        Tài khoản sẽ bị khóa và không thể đăng nhập lại.
      </p>
      <form method="post" action="<%=request.getContextPath()%>/member/delete-account"
            onsubmit="return confirm('⚠️ Bạn chắc chắn muốn đóng tài khoản?\n\nHành động này không thể hoàn tác và bạn sẽ mất tất cả dữ liệu!');">
        <button type="submit" class="btn-danger">
          <i class="fas fa-user-times"></i> Đóng tài khoản
        </button>
      </form>
    </div>
  </div>
</div>
</body>
</html>
