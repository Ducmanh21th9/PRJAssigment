<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Nâng cấp thành công - Nông Sản Việt</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      font-family: 'Inter', sans-serif;
      background: linear-gradient(135deg, #faf7f2, #e8f5e9);
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
    }
    .card {
      background: #ffffff;
      border-radius: 20px;
      padding: 30px 26px;
      max-width: 420px;
      width: 100%;
      box-shadow: 0 8px 30px rgba(0,0,0,0.12);
      text-align: center;
    }
    .icon {
      width: 70px;
      height: 70px;
      border-radius: 50%;
      background: #dcfce7;
      color: #15803d;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 32px;
      margin: 0 auto 16px;
    }
    h1 {
      font-size: 22px;
      margin-bottom: 10px;
      color: #14532d;
    }
    p {
      font-size: 14px;
      color: #555555;
      margin-bottom: 20px;
      line-height: 1.6;
    }
    .btn-row {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
      justify-content: center;
      margin-top: 10px;
    }
    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      padding: 10px 18px;
      border-radius: 999px;
      border: 2px solid #2c5f2d;
      background: #2c5f2d;
      color: #ffffff;
      font-size: 13px;
      font-weight: 600;
      text-decoration: none;
      transition: all 0.2s ease;
    }
    .btn.secondary {
      background: #ffffff;
      color: #2c5f2d;
    }
    .btn:hover {
      transform: translateY(-1px);
      box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    }
  </style>
</head>
<body>
<div class="card">
  <div class="icon">
    <i class="fas fa-check"></i>
  </div>
  <h1>Nâng cấp gói thành công!</h1>
  <p>
    Cảm ơn bạn đã tin tưởng sử dụng Nông Sản Việt.<br/>
    Gói subscription mới đã được kích hoạt. Bạn có thể bắt đầu sử dụng
    các tính năng nâng cao theo gói đã chọn.
  </p>
  <div class="btn-row">
    <a href="<%=request.getContextPath()%>/member/home" class="btn">
      <i class="fas fa-user"></i> Về trang thành viên
    </a>
    <a href="<%=request.getContextPath()%>/home" class="btn secondary">
      <i class="fas fa-home"></i> Về trang chủ
    </a>
  </div>
</div>
</body>
</html>

