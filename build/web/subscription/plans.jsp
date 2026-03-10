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
  <title>Chọn gói thành viên - Nông Sản Việt</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      font-family: 'Inter', sans-serif;
      background: linear-gradient(135deg, #faf7f2, #e8f5e9);
      min-height: 100vh;
      padding: 20px;
    }
    .container {
      max-width: 1100px;
      margin: 0 auto;
    }
    .header {
      background: linear-gradient(135deg, #2c5f2d, #1a3b1a);
      padding: 24px 28px;
      border-radius: 20px;
      color: #ffffff;
      margin-bottom: 24px;
      box-shadow: 0 5px 20px rgba(0,0,0,0.12);
      position: relative;
      overflow: hidden;
    }
    .header::before {
      content: '💳';
      position: absolute;
      right: 24px;
      top: 50%;
      transform: translateY(-50%);
      font-size: 70px;
      opacity: 0.2;
    }
    .header h1 {
      font-size: 26px;
      margin-bottom: 6px;
      font-weight: 800;
    }
    .header p {
      font-size: 14px;
      opacity: 0.95;
    }
    .header .current {
      margin-top: 10px;
      font-size: 13px;
    }
    .badge-tier {
      display: inline-block;
      padding: 4px 12px;
      border-radius: 999px;
      background: rgba(255,255,255,0.15);
      font-size: 12px;
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 1px;
    }
    .flash {
      margin-bottom: 16px;
      padding: 14px 18px;
      border-radius: 14px;
      background: #dcfce7;
      color: #166534;
      border: 2px solid #bbf7d0;
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 14px;
    }
    .plans {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
      gap: 20px;
      margin-top: 10px;
    }
    .plan-card {
      background: #ffffff;
      border-radius: 18px;
      padding: 22px 20px;
      box-shadow: 0 5px 18px rgba(0,0,0,0.08);
      border: 2px solid transparent;
      position: relative;
      overflow: hidden;
      transition: all 0.25s ease;
    }
    .plan-card.featured {
      border-color: #ffd93d;
      transform: translateY(-4px);
    }
    .plan-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 4px;
      background: linear-gradient(90deg, #2c5f2d, #ffd93d);
      opacity: 0;
      transition: opacity 0.25s ease;
    }
    .plan-card.featured::before {
      opacity: 1;
    }
    .plan-title {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 6px;
    }
    .plan-title h2 {
      font-size: 18px;
      font-weight: 700;
      color: #2c5f2d;
    }
    .plan-badge {
      font-size: 11px;
      text-transform: uppercase;
      letter-spacing: 1px;
      background: #ecfeff;
      color: #0f766e;
      padding: 4px 10px;
      border-radius: 999px;
      font-weight: 600;
    }
    .price {
      font-size: 22px;
      font-weight: 800;
      color: #1a3b1a;
      margin: 10px 0 4px;
    }
    .price span {
      font-size: 12px;
      font-weight: 500;
      color: #666666;
    }
    .desc {
      font-size: 13px;
      color: #666666;
      margin-bottom: 10px;
    }
    ul.features {
      list-style: none;
      margin: 10px 0 16px;
      padding: 0;
      font-size: 13px;
      color: #444444;
    }
    ul.features li {
      display: flex;
      align-items: center;
      gap: 8px;
      margin-bottom: 6px;
    }
    ul.features li i {
      font-size: 13px;
    }
    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      padding: 10px 18px;
      border-radius: 999px;
      font-size: 13px;
      font-weight: 600;
      border: 2px solid #2c5f2d;
      color: #2c5f2d;
      text-decoration: none;
      transition: all 0.2s ease;
      background: #ffffff;
      cursor: pointer;
    }
    .btn-primary {
      background: #2c5f2d;
      color: #ffffff;
    }
    .btn:hover {
      transform: translateY(-1px);
      box-shadow: 0 4px 12px rgba(0,0,0,0.12);
    }
    .btn[disabled] {
      opacity: 0.5;
      cursor: not-allowed;
      box-shadow: none;
      transform: none;
    }
    .footer-links {
      margin-top: 22px;
      font-size: 13px;
      color: #555555;
      display: flex;
      justify-content: space-between;
      gap: 10px;
      flex-wrap: wrap;
    }
    .footer-links a {
      color: #2c5f2d;
      text-decoration: none;
      font-weight: 600;
    }
    @media (max-width: 768px) {
      .header h1 { font-size: 22px; }
      .plans { grid-template-columns: 1fr; }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="header">
    <h1>Chọn gói thành viên phù hợp</h1>
    <p>Truy cập sâu hơn vào dữ liệu nông sản, theo dõi watchlist và nhận cảnh báo giá.</p>
    <div class="current">
      Gói hiện tại:
      <span class="badge-tier">
        <i class="fas fa-user-circle"></i>
        <%= (u != null) ? u.getSubscriptionTierLabel() : "Khách chưa đăng nhập" %>
      </span>
    </div>
  </div>

  <% if (flash != null) { %>
  <div class="flash">
    <i class="fas fa-info-circle"></i>
    <span><%= flash %></span>
  </div>
  <% } %>

  <div class="plans">
    <!-- FREE -->
    <div class="plan-card">
      <div class="plan-title">
        <h2>FREE</h2>
        <span class="plan-badge">Dành cho bắt đầu</span>
      </div>
      <div class="price">0₫ <span>/ năm</span></div>
      <p class="desc">Phù hợp khi bạn chỉ cần xem nhanh thông tin sản phẩm và giá hiện tại.</p>
      <ul class="features">
        <li><i class="fas fa-check text-success"></i> Xem danh sách nông sản</li>
        <li><i class="fas fa-check text-success"></i> Xem giá hiện tại</li>
        <li><i class="fas fa-times" style="color:#dc2626;"></i> Không có watchlist</li>
        <li><i class="fas fa-times" style="color:#dc2626;"></i> Không có cảnh báo giá</li>
        <li><i class="fas fa-times" style="color:#dc2626;"></i> Không có lịch sử giá</li>
      </ul>
      <button class="btn" disabled>
        <i class="fas fa-circle-check"></i> Gói mặc định
      </button>
    </div>

    <!-- BASIC -->
    <div class="plan-card featured">
      <div class="plan-title">
        <h2>BASIC</h2>
        <span class="plan-badge">Phổ biến</span>
      </div>
      <div class="price">499.000₫ <span>/ năm</span></div>
      <p class="desc">Theo dõi danh sách nông sản quan tâm, xem lịch sử giá 7 ngày và nhận cảnh báo cơ bản.</p>
      <ul class="features">
        <li><i class="fas fa-check" style="color:#15803d;"></i> Tất cả quyền của FREE</li>
        <li><i class="fas fa-check" style="color:#15803d;"></i> Watchlist tối đa 5 sản phẩm</li>
        <li><i class="fas fa-check" style="color:#15803d;"></i> Lịch sử giá 7 ngày</li>
        <li><i class="fas fa-check" style="color:#15803d;"></i> Cảnh báo giá cơ bản</li>
        <li><i class="fas fa-check" style="color:#15803d;"></i> Xu hướng cơ bản</li>
      </ul>
      <form method="post" action="<%=request.getContextPath()%>/subscription/upgrade">
        <input type="hidden" name="tier" value="BASIC"/>
        <button type="submit" class="btn btn-primary">
          <i class="fas fa-arrow-up-right-from-square"></i> Nâng cấp lên BASIC
        </button>
      </form>
    </div>

    <!-- PREMIUM -->
    <div class="plan-card">
      <div class="plan-title">
        <h2>PREMIUM</h2>
        <span class="plan-badge">Chuyên nghiệp</span>
      </div>
      <div class="price">999.000₫ <span>/ năm</span></div>
      <p class="desc">Phù hợp cho doanh nghiệp hoặc nhà phân phối cần phân tích sâu, báo cáo và API.</p>
      <ul class="features">
        <li><i class="fas fa-check" style="color:#15803d;"></i> Tất cả quyền của BASIC</li>
        <li><i class="fas fa-check" style="color:#15803d;"></i> Watchlist không giới hạn</li>
        <li><i class="fas fa-check" style="color:#15803d;"></i> Lịch sử giá 30 ngày</li>
        <li><i class="fas fa-check" style="color:#15803d;"></i> Dự đoán xu hướng nâng cao</li>
        <li><i class="fas fa-check" style="color:#15803d;"></i> Báo cáo xuất Excel/PDF</li>
      </ul>
      <form method="post" action="<%=request.getContextPath()%>/subscription/upgrade">
        <input type="hidden" name="tier" value="PREMIUM"/>
        <button type="submit" class="btn btn-primary">
          <i class="fas fa-crown"></i> Nâng cấp lên PREMIUM
        </button>
      </form>
    </div>
  </div>

  <div class="footer-links">
    <span><i class="fas fa-shield-alt"></i> Thanh toán demo (mock) – không trừ tiền thật.</span>
    <span>
      <a href="<%=request.getContextPath()%>/member/home"><i class="fas fa-user"></i> Về trang thành viên</a>
      &nbsp;|&nbsp;
      <a href="<%=request.getContextPath()%>/home"><i class="fas fa-home"></i> Trang chủ</a>
    </span>
  </div>
</div>
</body>
</html>

