<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Đổi mật khẩu - Nông Sản Việt</title>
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
      max-width: 550px;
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
    }
    
    .card-header {
      text-align: center;
      margin-bottom: 30px;
      padding-bottom: 20px;
      border-bottom: 2px solid var(--off-white);
    }
    
    .card-header .icon {
      width: 80px;
      height: 80px;
      background: linear-gradient(135deg, rgba(44,95,45,0.1), rgba(255,217,61,0.1));
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      margin: 0 auto 20px;
    }
    
    .card-header .icon i {
      font-size: 36px;
      color: var(--primary-green);
    }
    
    .card-header h2 {
      font-size: 26px;
      color: var(--primary-green);
      margin-bottom: 8px;
      font-weight: 800;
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
    
    .password-strength {
      height: 4px;
      background: var(--gray-light);
      border-radius: 2px;
      margin-top: 8px;
      overflow: hidden;
    }
    
    .password-strength-bar {
      height: 100%;
      width: 0;
      transition: all 0.3s;
      border-radius: 2px;
    }
    
    .strength-weak { width: 33%; background: var(--red); }
    .strength-medium { width: 66%; background: #f59e0b; }
    .strength-strong { width: 100%; background: var(--primary-green); }
    
    .hint {
      font-size: 12px;
      color: var(--text-light);
      margin-top: 6px;
      padding-left: 5px;
    }
    
    button {
      width: 100%;
      padding: 15px;
      border: none;
      border-radius: 12px;
      background: linear-gradient(135deg, var(--primary-green), var(--primary-green-dark));
      color: var(--white);
      font-size: 15px;
      font-weight: 700;
      cursor: pointer;
      transition: var(--transition);
      margin-top: 10px;
      text-transform: uppercase;
      letter-spacing: 0.5px;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
    }
    
    button:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 20px rgba(44, 95, 45, 0.3);
    }
    
    .security-tips {
      background: #ecfdf5;
      border: 2px solid #a7f3d0;
      border-radius: 12px;
      padding: 20px;
      margin-top: 25px;
    }
    
    .security-tips h4 {
      color: var(--primary-green);
      font-size: 15px;
      margin-bottom: 12px;
      display: flex;
      align-items: center;
      gap: 8px;
    }
    
    .security-tips ul {
      list-style: none;
      padding: 0;
    }
    
    .security-tips li {
      color: #166534;
      font-size: 13px;
      padding: 6px 0;
      padding-left: 24px;
      position: relative;
    }
    
    .security-tips li::before {
      content: '✓';
      position: absolute;
      left: 0;
      color: var(--primary-green);
      font-weight: bold;
    }
    
    @media (max-width: 768px) {
      .card {
        padding: 25px 20px;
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
      <div class="icon">
        <i class="fas fa-key"></i>
      </div>
      <h2>Đổi mật khẩu</h2>
      <p>Vì lý do an toàn, hãy đặt mật khẩu đủ mạnh và không chia sẻ cho bất kỳ ai.</p>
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

    <form method="post" action="<%=request.getContextPath()%>/member/change-password" id="changePasswordForm">
      <div class="form-group">
        <label>Mật khẩu hiện tại</label>
        <div class="input-wrapper">
          <i class="fas fa-lock"></i>
          <input type="password" name="currentPassword" required />
        </div>
      </div>

      <div class="form-group">
        <label>Mật khẩu mới</label>
        <div class="input-wrapper">
          <i class="fas fa-lock"></i>
          <input type="password" name="newPassword" id="newPassword" minlength="6" required />
        </div>
        <div class="password-strength">
          <div class="password-strength-bar" id="strengthBar"></div>
        </div>
        <div class="hint">Tối thiểu 6 ký tự</div>
      </div>

      <div class="form-group">
        <label>Nhập lại mật khẩu mới</label>
        <div class="input-wrapper">
          <i class="fas fa-lock"></i>
          <input type="password" name="confirmPassword" id="confirmPassword" minlength="6" required />
        </div>
      </div>

      <button type="submit">
        <i class="fas fa-save"></i> Lưu mật khẩu mới
      </button>
    </form>

    <div class="security-tips">
      <h4><i class="fas fa-shield-alt"></i> Mẹo bảo mật</h4>
      <ul>
        <li>Sử dụng ít nhất 8 ký tự</li>
        <li>Kết hợp chữ hoa, chữ thường, số và ký tự đặc biệt</li>
        <li>Không sử dụng thông tin cá nhân dễ đoán</li>
        <li>Thay đổi mật khẩu định kỳ</li>
        <li>Không chia sẻ mật khẩu với bất kỳ ai</li>
      </ul>
    </div>
  </div>
</div>

<script>
  const newPassword = document.getElementById('newPassword');
  const strengthBar = document.getElementById('strengthBar');
  const confirmPassword = document.getElementById('confirmPassword');
  const form = document.getElementById('changePasswordForm');
  
  newPassword.addEventListener('input', function() {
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
  
  form.addEventListener('submit', function(e) {
    if (newPassword.value !== confirmPassword.value) {
      e.preventDefault();
      alert('⚠️ Mật khẩu nhập lại không khớp!');
    }
  });
</script>
</body>
</html>
