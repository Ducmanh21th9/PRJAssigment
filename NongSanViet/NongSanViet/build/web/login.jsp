<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Đăng nhập - Nông Sản Việt</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    
    :root {
      --primary-green: #2c5f2d;
      --primary-green-light: #3a7b3a;
      --primary-green-dark: #1a3b1a;
      --accent-yellow: #ffd93d;
      --accent-yellow-dark: #ffd32a;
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
      background: linear-gradient(135deg, var(--primary-green) 0%, var(--primary-green-dark) 100%);
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
      position: relative;
      overflow: hidden;
    }
    
    body::before {
      content: '';
      position: absolute;
      top: -50%;
      right: -50%;
      width: 200%;
      height: 200%;
      background: radial-gradient(circle, rgba(255,217,61,0.1) 0%, transparent 70%);
      animation: rotate 30s linear infinite;
    }
    
    @keyframes rotate {
      from { transform: rotate(0deg); }
      to { transform: rotate(360deg); }
    }
    
    .container {
      max-width: 450px;
      width: 100%;
      background: var(--white);
      padding: 40px 35px;
      border-radius: 20px;
      box-shadow: 0 20px 60px rgba(0,0,0,0.3);
      position: relative;
      z-index: 2;
      animation: slideIn 0.5s ease;
    }
    
    @keyframes slideIn {
      from {
        opacity: 0;
        transform: translateY(30px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }
    
    .header {
      text-align: center;
      margin-bottom: 35px;
    }
    
    .logo {
      font-size: 3rem;
      margin-bottom: 10px;
      animation: bounce 2s infinite;
    }
    
    @keyframes bounce {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-10px); }
    }
    
    .header h1 {
      font-size: 28px;
      color: var(--primary-green);
      margin-bottom: 8px;
      font-weight: 800;
    }
    
    .header p {
      color: var(--text-light);
      font-size: 14px;
    }
    
    .alert {
      padding: 12px 16px;
      border-radius: 12px;
      margin-bottom: 20px;
      font-size: 14px;
      display: flex;
      align-items: center;
      gap: 10px;
      animation: slideDown 0.3s ease;
    }
    
    @keyframes slideDown {
      from {
        opacity: 0;
        transform: translateY(-10px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }
    
    .alert-error {
      background: #fee2e2;
      color: #991b1b;
      border: 1px solid #fecaca;
    }
    
    .alert-success {
      background: #dcfce7;
      color: #166534;
      border: 1px solid #bbf7d0;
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
      padding: 14px 14px 14px 45px;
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
    
    button {
      width: 100%;
      padding: 15px;
      border: none;
      border-radius: 12px;
      background: linear-gradient(135deg, var(--primary-green) 0%, var(--primary-green-dark) 100%);
      color: var(--white);
      font-size: 16px;
      font-weight: 700;
      cursor: pointer;
      transition: var(--transition);
      margin-top: 10px;
      text-transform: uppercase;
      letter-spacing: 1px;
    }
    
    button:hover {
      transform: translateY(-2px);
      box-shadow: 0 10px 25px rgba(44, 95, 45, 0.4);
    }
    
    button:active {
      transform: translateY(0);
    }
    
    .divider {
      margin: 25px 0;
      text-align: center;
      position: relative;
    }
    
    .divider::before {
      content: '';
      position: absolute;
      left: 0;
      top: 50%;
      width: 100%;
      height: 1px;
      background: var(--gray-light);
    }
    
    .divider span {
      background: var(--white);
      padding: 0 15px;
      position: relative;
      color: var(--text-light);
      font-size: 13px;
    }
    
    .footer {
      text-align: center;
      margin-top: 25px;
      font-size: 14px;
      color: var(--text-light);
    }
    
    .footer a {
      color: var(--primary-green);
      text-decoration: none;
      font-weight: 600;
      transition: var(--transition);
    }
    
    .footer a:hover {
      color: var(--primary-green-light);
      text-decoration: underline;
    }
    
    @media (max-width: 480px) {
      .container {
        padding: 30px 25px;
      }
      .header h1 {
        font-size: 24px;
      }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="header">
    <div class="logo">🌾</div>
    <h1>Đăng nhập</h1>
    <p>Chào mừng trở lại với Nông Sản Việt</p>
  </div>

  <%
    String successMsg = (String) session.getAttribute("successMessage");
    if (successMsg != null) {
      session.removeAttribute("successMessage");
  %>
    <div class="alert alert-success">
      <i class="fas fa-check-circle"></i>
      <%= successMsg %>
    </div>
  <%
    }

    String err = (String) request.getAttribute("error");
    if (err != null) {
  %>
    <div class="alert alert-error">
      <i class="fas fa-exclamation-circle"></i>
      <%= err %>
    </div>
  <%
    }
  %>

  <form method="post" action="<%=request.getContextPath()%>/login">
    <div class="form-group">
      <label>Tài khoản hoặc Email</label>
      <div class="input-wrapper">
        <i class="fas fa-user"></i>
        <input type="text" name="username" required autofocus />
      </div>
    </div>

    <div class="form-group">
      <label>Mật khẩu</label>
      <div class="input-wrapper">
        <i class="fas fa-lock"></i>
        <input type="password" name="password" required />
      </div>
    </div>

    <button type="submit">
      <i class="fas fa-sign-in-alt"></i> Đăng nhập
    </button>
  </form>

  <div class="divider">
    <span>hoặc</span>
  </div>

  <div class="footer">
    Chưa có tài khoản? <a href="<%=request.getContextPath()%>/register">Đăng ký ngay</a>
    <br><br>
    <a href="<%=request.getContextPath()%>/home">
      <i class="fas fa-arrow-left"></i> Về trang chủ
    </a>
  </div>
</div>
</body>
</html>
