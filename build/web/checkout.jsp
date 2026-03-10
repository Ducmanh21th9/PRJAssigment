<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
  Object subtotalObj = request.getAttribute("subtotal");
  Object totalKgObj = request.getAttribute("totalKg");
  Object shippingFeeObj = request.getAttribute("shippingFee");
  String err = (String) request.getAttribute("error");
  String couponError = (String) request.getAttribute("couponError");
  
  double subtotal = (subtotalObj != null) ? (double) subtotalObj : 0;
  double totalKg = (totalKgObj != null) ? (double) totalKgObj : 0;
  long shippingFee = (shippingFeeObj != null) ? (long) shippingFeeObj : 0;
  double total = subtotal + shippingFee;
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Thanh toán - Nông Sản Việt</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body {
      font-family: 'Inter', system-ui, -apple-system, sans-serif;
      background: linear-gradient(135deg, #2c5f2d 0%, #1a3d1b 100%);
      min-height: 100vh;
      padding: 20px 0;
    }
    .container {
      max-width: 1100px;
      margin: 0 auto;
      padding: 0 20px;
    }
    .header {
      text-align: center;
      color: white;
      margin-bottom: 30px;
      animation: fadeInDown 0.6s ease;
    }
    .header h1 {
      font-size: 32px;
      font-weight: 800;
      margin-bottom: 8px;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 12px;
    }
    .header p {
      opacity: 0.9;
      font-size: 15px;
    }
    .main-grid {
      display: grid;
      grid-template-columns: 1fr 380px;
      gap: 24px;
      align-items: start;
    }
    .card {
      background: white;
      border-radius: 16px;
      padding: 24px;
      box-shadow: 0 10px 40px rgba(0,0,0,0.15);
      animation: fadeInUp 0.6s ease;
    }
    .card h3 {
      font-size: 18px;
      font-weight: 700;
      color: #2c5f2d;
      margin-bottom: 20px;
      display: flex;
      align-items: center;
      gap: 10px;
    }
    .form-group {
      margin-bottom: 18px;
    }
    .form-group label {
      display: block;
      font-weight: 600;
      color: #333;
      margin-bottom: 8px;
      font-size: 14px;
    }
    .form-group label i {
      color: #2c5f2d;
      margin-right: 6px;
      width: 16px;
    }
    .input-wrapper {
      position: relative;
    }
    .input-wrapper i {
      position: absolute;
      left: 14px;
      top: 50%;
      transform: translateY(-50%);
      color: #999;
      font-size: 14px;
    }
    input, select, textarea {
      width: 100%;
      padding: 12px 14px 12px 40px;
      border: 2px solid #e5e7eb;
      border-radius: 10px;
      font-size: 14px;
      font-family: inherit;
      transition: all 0.3s;
    }
    input:focus, select:focus, textarea:focus {
      outline: none;
      border-color: #2c5f2d;
      box-shadow: 0 0 0 3px rgba(44, 95, 45, 0.1);
    }
    .row {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 16px;
    }
    .alert {
      padding: 14px 16px;
      border-radius: 10px;
      margin-bottom: 20px;
      display: flex;
      align-items: center;
      gap: 10px;
      animation: shake 0.5s;
    }
    .alert-error {
      background: #fee;
      border: 1px solid #fcc;
      color: #c33;
    }
    .summary-box {
      position: sticky;
      top: 20px;
    }
    .summary-item {
      display: flex;
      justify-content: space-between;
      padding: 12px 0;
      border-bottom: 1px solid #f0f0f0;
      font-size: 14px;
    }
    .summary-item:last-child {
      border-bottom: none;
    }
    .summary-item.total {
      font-size: 20px;
      font-weight: 800;
      color: #2c5f2d;
      padding-top: 16px;
      margin-top: 8px;
      border-top: 2px solid #2c5f2d;
    }
    .btn {
      width: 100%;
      padding: 16px;
      background: linear-gradient(135deg, #2c5f2d 0%, #1a3d1b 100%);
      color: white;
      border: none;
      border-radius: 12px;
      font-size: 16px;
      font-weight: 700;
      cursor: pointer;
      transition: all 0.3s;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
      margin-top: 20px;
    }
    .btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 20px rgba(44, 95, 45, 0.3);
    }
    .btn:active {
      transform: translateY(0);
    }
    .payment-methods {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 10px;
      margin-top: 10px;
    }
    .payment-option {
      padding: 12px;
      border: 2px solid #e5e7eb;
      border-radius: 10px;
      cursor: pointer;
      transition: all 0.3s;
      text-align: center;
      font-size: 13px;
      font-weight: 600;
    }
    .payment-option:hover {
      border-color: #2c5f2d;
      background: #f0f7f0;
    }
    .payment-option input[type="radio"] {
      display: none;
    }
    .payment-option input[type="radio"]:checked + label {
      color: #2c5f2d;
    }
    .payment-option.selected {
      border-color: #2c5f2d;
      background: #f0f7f0;
    }
    @keyframes fadeInDown {
      from { opacity: 0; transform: translateY(-20px); }
      to { opacity: 1; transform: translateY(0); }
    }
    @keyframes fadeInUp {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }
    @keyframes shake {
      0%, 100% { transform: translateX(0); }
      25% { transform: translateX(-10px); }
      75% { transform: translateX(10px); }
    }
    @media (max-width: 768px) {
      .main-grid {
        grid-template-columns: 1fr;
      }
      .row {
        grid-template-columns: 1fr;
      }
      .summary-box {
        position: static;
      }
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="header">
      <h1><i class="fas fa-shopping-cart"></i> Thanh toán đơn hàng</h1>
      <p>Vui lòng điền đầy đủ thông tin để hoàn tất đơn hàng</p>
    </div>

    <% if (err != null) { %>
      <div class="alert alert-error">
        <i class="fas fa-exclamation-circle"></i>
        <span><%=err%></span>
      </div>
    <% } %>
    <% if (couponError != null) { %>
      <div class="alert alert-error">
        <i class="fas fa-tag"></i>
        <span><%=couponError%></span>
      </div>
    <% } %>

    <form method="post" action="<%=request.getContextPath()%>/checkout">
      <div class="main-grid">
        <div>
          <div class="card" style="margin-bottom: 20px;">
            <h3><i class="fas fa-user"></i> Thông tin người nhận</h3>
            <div class="row">
              <div class="form-group">
                <label><i class="fas fa-user"></i> Họ và tên</label>
                <div class="input-wrapper">
                  <i class="fas fa-user"></i>
                  <input type="text" name="customerName" placeholder="Nguyễn Văn A" required>
                </div>
              </div>
              <div class="form-group">
                <label><i class="fas fa-phone"></i> Số điện thoại</label>
                <div class="input-wrapper">
                  <i class="fas fa-phone"></i>
                  <input type="tel" name="phone" placeholder="0912345678" required>
                </div>
              </div>
            </div>
          </div>

          <div class="card" style="margin-bottom: 20px;">
            <h3><i class="fas fa-truck"></i> Hình thức giao hàng</h3>
            <div class="form-group">
              <label><i class="fas fa-shipping-fast"></i> Chọn hình thức</label>
              <div class="input-wrapper">
                <i class="fas fa-shipping-fast"></i>
                <select id="shippingMethod" name="shippingMethod" onchange="toggleShipping()" required>
                  <option value="DELIVERY">🚚 Giao tận nơi</option>
                  <option value="PICKUP">🏪 Nhận tại cửa hàng</option>
                </select>
              </div>
            </div>

            <div id="deliveryBox" style="margin-top: 16px;">
              <div class="form-group">
                <label><i class="fas fa-map-marker-alt"></i> Địa chỉ giao hàng</label>
                <div class="input-wrapper">
                  <i class="fas fa-map-marker-alt"></i>
                  <input type="text" name="address" placeholder="Số nhà, đường, phường/xã, quận/huyện, tỉnh/thành">
                </div>
              </div>
            </div>

            <div id="pickupBox" style="margin-top: 16px; display: none;">
              <div class="form-group">
                <label><i class="fas fa-store"></i> Chọn cửa hàng</label>
                <div class="input-wrapper">
                  <i class="fas fa-store"></i>
                  <select name="pickupStore">
                    <option value="">-- Chọn cửa hàng --</option>
                    <option value="Cửa hàng Quận 1">🏪 Cửa hàng Quận 1</option>
                    <option value="Cửa hàng Thủ Đức">🏪 Cửa hàng Thủ Đức</option>
                    <option value="Cửa hàng Bình Thạnh">🏪 Cửa hàng Bình Thạnh</option>
                  </select>
                </div>
              </div>
            </div>
          </div>

          <div class="card">
            <h3><i class="fas fa-credit-card"></i> Phương thức thanh toán</h3>
            <div class="form-group">
              <label><i class="fas fa-wallet"></i> Chọn phương thức</label>
              <div class="input-wrapper">
                <i class="fas fa-wallet"></i>
                <select name="paymentMethod" required>
                  <option value="COD">💵 Tiền mặt khi nhận hàng (COD)</option>
                  <option value="BANK">🏦 Chuyển khoản ngân hàng</option>
                  <option value="MOMO">📱 Ví MoMo</option>
                  <option value="ZALOPAY">💳 ZaloPay</option>
                  <option value="CARD">💳 Thẻ ngân hàng</option>
                </select>
              </div>
            </div>

            <div class="form-group" style="margin-bottom: 0;">
              <label><i class="fas fa-tag"></i> Mã giảm giá (nếu có)</label>
              <div class="input-wrapper">
                <i class="fas fa-tag"></i>
                <input type="text" name="coupon" placeholder="Nhập mã giảm giá">
              </div>
              <p style="font-size: 12px; color: #999; margin-top: 6px; padding-left: 40px;">
                <i class="fas fa-info-circle"></i> Mã sẽ được kiểm tra điều kiện trước khi áp dụng
              </p>
            </div>
          </div>
        </div>

        <div class="summary-box">
          <div class="card">
            <h3><i class="fas fa-receipt"></i> Tóm tắt đơn hàng</h3>
            <div class="summary-item">
              <span>Tạm tính:</span>
              <strong><%= String.format("%,.0f", subtotal) %> ₫</strong>
            </div>
            <div class="summary-item">
              <span>Tổng khối lượng:</span>
              <strong><%= String.format("%.1f", totalKg) %> kg</strong>
            </div>
            <div class="summary-item">
              <span>Phí vận chuyển:</span>
              <strong><%= String.format("%,d", shippingFee) %> ₫</strong>
            </div>
            <div class="summary-item total">
              <span>Tổng cộng:</span>
              <span><%= String.format("%,.0f", total) %> ₫</span>
            </div>
            <button type="submit" class="btn">
              <i class="fas fa-check-circle"></i>
              Xác nhận đặt hàng
            </button>
          </div>
        </div>
      </div>
    </form>
  </div>

  <script>
    function toggleShipping() {
      const method = document.getElementById("shippingMethod").value;
      const deliveryBox = document.getElementById("deliveryBox");
      const pickupBox = document.getElementById("pickupBox");
      
      if (method === "DELIVERY") {
        deliveryBox.style.display = "block";
        pickupBox.style.display = "none";
      } else {
        deliveryBox.style.display = "none";
        pickupBox.style.display = "block";
      }
    }
    
    window.addEventListener("DOMContentLoaded", toggleShipping);
  </script>
</body>
</html>