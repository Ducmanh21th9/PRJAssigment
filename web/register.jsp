<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Đăng ký tài khoản - Nông Sản Việt</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
    }
    .container {
      max-width: 480px;
      width: 100%;
      background: #fff;
      padding: 40px 32px;
      border-radius: 16px;
      box-shadow: 0 20px 60px rgba(0,0,0,0.3);
    }
    .header {
      text-align: center;
      margin-bottom: 32px;
    }
    .header h1 {
      font-size: 28px;
      color: #1f2937;
      margin-bottom: 8px;
      font-weight: 700;
    }
    .header p {
      color: #6b7280;
      font-size: 14px;
    }
    .alert {
      padding: 12px 16px;
      border-radius: 10px;
      margin-bottom: 20px;
      font-size: 14px;
      display: flex;
      align-items: center;
      gap: 8px;
    }
    .alert-error {
      background: #fee2e2;
      color: #991b1b;
      border: 1px solid #fecaca;
    }
    .alert-success {
      background: #d1fae5;
      color: #065f46;
      border: 1px solid #a7f3d0;
    }
    .form-group {
      margin-bottom: 20px;
    }
    label {
      display: block;
      margin-bottom: 6px;
      font-size: 14px;
      font-weight: 500;
      color: #374151;
    }
    label .required {
      color: #dc2626;
    }
    input {
      width: 100%;
      padding: 12px 14px;
      border: 2px solid #e5e7eb;
      border-radius: 10px;
      font-size: 14px;
      transition: all 0.2s;
      font-family: inherit;
    }
    input:focus {
      outline: none;
      border-color: #667eea;
      box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
    }
    input.error {
      border-color: #ef4444;
    }
    .hint {
      font-size: 12px;
      color: #6b7280;
      margin-top: 4px;
    }
    .password-strength {
      height: 4px;
      background: #e5e7eb;
      border-radius: 2px;
      margin-top: 6px;
      overflow: hidden;
    }
    .password-strength-bar {
      height: 100%;
      width: 0;
      transition: all 0.3s;
      border-radius: 2px;
    }
    .strength-weak { width: 33%; background: #ef4444; }
    .strength-medium { width: 66%; background: #f59e0b; }
    .strength-strong { width: 100%; background: #10b981; }
    button {
      width: 100%;
      padding: 14px;
      border: none;
      border-radius: 10px;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: #fff;
      font-size: 15px;
      font-weight: 600;
      cursor: pointer;
      transition: transform 0.2s, box-shadow 0.2s;
      margin-top: 8px;
    }
    button:hover {
      transform: translateY(-2px);
      box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
    }
    button:active {
      transform: translateY(0);
    }
    .footer {
      margin-top: 24px;
      text-align: center;
      font-size: 14px;
      color: #6b7280;
    }
    .footer a {
      color: #667eea;
      text-decoration: none;
      font-weight: 500;
    }
    .footer a:hover {
      text-decoration: underline;
    }
    .divider {
      margin: 20px 0;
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
      background: #e5e7eb;
    }
    .divider span {
      background: #fff;
      padding: 0 12px;
      position: relative;
      color: #9ca3af;
      font-size: 13px;
    }
    @media (max-width: 480px) {
      .container {
        padding: 32px 24px;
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
    <h1>🌾 Tạo tài khoản</h1>
    <p>Đăng ký để trải nghiệm mua sắm nông sản tươi ngon</p>
  </div>

  <%
    String error = (String) request.getAttribute("error");
    if (error != null) {
  %>
  <div class="alert alert-error">
    ⚠️ <%= error %>
  </div>
  <%
    }
    
    String username = (String) request.getAttribute("username");
    String fullName = (String) request.getAttribute("fullName");
    String email = (String) request.getAttribute("email");
  %>

  <form method="post" action="<%=request.getContextPath()%>/register" id="registerForm">
    <div class="form-group">
      <label>Username <span class="required">*</span></label>
      <input type="text" name="username" id="username" 
             value="<%= username != null ? username : "" %>"
             pattern="[a-zA-Z0-9_]{3,20}" 
             title="Chỉ chữ, số và gạch dưới (3-20 ký tự)"
             required />
      <div class="hint">Chỉ chữ, số và gạch dưới (3-20 ký tự)</div>
    </div>

    <div class="form-group">
      <label>Họ và tên <span class="required">*</span></label>
      <input type="text" name="fullName" id="fullName" 
             value="<%= fullName != null ? fullName : "" %>"
             required />
    </div>

    <div class="form-group">
      <label>Email <span class="required">*</span></label>
      <input type="email" name="email" id="email" 
             value="<%= email != null ? email : "" %>"
             required />
    </div>

    <div class="form-group">
      <label>Mật khẩu <span class="required">*</span></label>
      <input type="password" name="password" id="password" 
             minlength="6" required />
      <div class="password-strength">
        <div class="password-strength-bar" id="strengthBar"></div>
      </div>
      <div class="hint">Tối thiểu 6 ký tự</div>
    </div>

    <div class="form-group">
      <label>Nhập lại mật khẩu <span class="required">*</span></label>
      <input type="password" name="confirmPassword" id="confirmPassword" 
             minlength="6" required />
    </div>

    <button type="submit">Đăng ký ngay</button>
  </form>

  <div class="divider">
    <span>hoặc</span>
  </div>

  <div class="footer">
    Đã có tài khoản? <a href="<%=request.getContextPath()%>/login">Đăng nhập</a>
    <br><br>
    <a href="<%=request.getContextPath()%>/home">← Về trang chủ</a>
  </div>
</div>

<script>
  // Password strength indicator
  const passwordInput = document.getElementById('password');
  const strengthBar = document.getElementById('strengthBar');
  
  passwordInput.addEventListener('input', function() {
    const password = this.value;
    const strength = calculatePasswordStrength(password);
    
    strengthBar.className = 'password-strength-bar';
    if (strength >= 3) {
      strengthBar.classList.add('strength-strong');
    } else if (strength >= 2) {
      strengthBar.classList.add('strength-medium');
    } else if (strength >= 1) {
      strengthBar.classList.add('strength-weak');
    }
  });
  
  function calculatePasswordStrength(password) {
    let strength = 0;
    if (password.length >= 6) strength++;
    if (password.length >= 10) strength++;
    if (/[a-z]/.test(password) && /[A-Z]/.test(password)) strength++;
    if (/\d/.test(password)) strength++;
    if (/[^a-zA-Z0-9]/.test(password)) strength++;
    return strength;
  }
  
  // Confirm password validation
  const form = document.getElementById('registerForm');
  const confirmPassword = document.getElementById('confirmPassword');
  
  form.addEventListener('submit', function(e) {
    if (passwordInput.value !== confirmPassword.value) {
      e.preventDefault();
      confirmPassword.classList.add('error');
      alert('Mật khẩu nhập lại không khớp!');
    }
  });
  
  confirmPassword.addEventListener('input', function() {
    this.classList.remove('error');
  });
</script>
</body>
</html>
