<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="dao.OrderDAO.OrderSummary"%>
<%
  List<OrderSummary> orders = (List<OrderSummary>) request.getAttribute("orders");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Đơn hàng của tôi - Nông Sản Việt</title>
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
      max-width: 1000px;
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
      margin-bottom: 30px;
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
    
    .orders-container {
      display: flex;
      flex-direction: column;
      gap: 20px;
    }
    
    .order-card {
      background: var(--off-white);
      border: 2px solid var(--gray-light);
      border-radius: 16px;
      padding: 20px;
      transition: var(--transition);
    }
    
    .order-card:hover {
      border-color: var(--primary-green);
      box-shadow: 0 5px 15px rgba(44,95,45,0.1);
    }
    
    .order-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 15px;
      flex-wrap: wrap;
      gap: 10px;
    }
    
    .order-id {
      font-size: 18px;
      font-weight: 700;
      color: var(--primary-green);
    }
    
    .order-id i {
      margin-right: 8px;
    }
    
    .status-badge {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      padding: 8px 16px;
      border-radius: 50px;
      font-size: 12px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }
    
    .status-PENDING {
      background: #fef3c7;
      color: #92400e;
      border: 2px solid #fde68a;
    }
    
    .status-PROCESSING {
      background: #dbeafe;
      color: #1e40af;
      border: 2px solid #bfdbfe;
    }
    
    .status-COMPLETED {
      background: #d1fae5;
      color: #065f46;
      border: 2px solid #a7f3d0;
    }
    
    .status-CANCELLED {
      background: #fee2e2;
      color: #991b1b;
      border: 2px solid #fecaca;
    }
    
    .order-details {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 15px;
    }
    
    .detail-item {
      display: flex;
      flex-direction: column;
      gap: 4px;
    }
    
    .detail-label {
      font-size: 12px;
      color: var(--text-light);
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }
    
    .detail-value {
      font-size: 15px;
      color: var(--text-dark);
      font-weight: 600;
    }
    
    .order-total {
      font-size: 20px;
      color: var(--primary-green);
      font-weight: 800;
    }
    
    .empty-state {
      text-align: center;
      padding: 60px 20px;
    }
    
    .empty-state i {
      font-size: 80px;
      color: var(--gray-light);
      margin-bottom: 20px;
    }
    
    .empty-state h3 {
      font-size: 22px;
      color: var(--text-dark);
      margin-bottom: 10px;
    }
    
    .empty-state p {
      color: var(--text-light);
      font-size: 15px;
      margin-bottom: 25px;
    }
    
    .btn {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      padding: 12px 24px;
      background: linear-gradient(135deg, var(--primary-green), var(--primary-green-dark));
      color: var(--white);
      text-decoration: none;
      border-radius: 12px;
      font-weight: 600;
      transition: var(--transition);
    }
    
    .btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 20px rgba(44, 95, 45, 0.3);
    }
    
    @media (max-width: 768px) {
      .card {
        padding: 25px 20px;
      }
      .order-header {
        flex-direction: column;
        align-items: flex-start;
      }
      .order-details {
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
      <h2><i class="fas fa-shopping-bag"></i> Đơn hàng của tôi</h2>
      <p>Theo dõi trạng thái các đơn hàng bạn đã đặt trên Nông Sản Việt.</p>
    </div>

    <% if (orders == null || orders.isEmpty()) { %>
      <div class="empty-state">
        <i class="fas fa-box-open"></i>
        <h3>Chưa có đơn hàng nào</h3>
        <p>Bạn chưa đặt đơn hàng nào. Hãy khám phá các sản phẩm nông sản tươi ngon của chúng tôi!</p>
        <a href="<%=request.getContextPath()%>/products" class="btn">
          <i class="fas fa-leaf"></i> Mua sắm ngay
        </a>
      </div>
    <% } else {
         java.text.NumberFormat nf = java.text.NumberFormat.getInstance(new java.util.Locale("vi","VN"));
    %>
      <div class="orders-container">
        <% for (OrderSummary o : orders) {
             String st = o.getStatus() == null ? "PENDING" : o.getStatus().trim().toUpperCase();
             String statusIcon = "";
             switch(st) {
               case "PENDING": statusIcon = "fa-clock"; break;
               case "PROCESSING": statusIcon = "fa-spinner"; break;
               case "COMPLETED": statusIcon = "fa-check-circle"; break;
               case "CANCELLED": statusIcon = "fa-times-circle"; break;
               default: statusIcon = "fa-question-circle";
             }
        %>
          <div class="order-card">
            <div class="order-header">
              <div class="order-id">
                <i class="fas fa-receipt"></i>
                Đơn hàng #<%=o.getOrderId()%>
              </div>
              <span class="status-badge status-<%=st%>">
                <i class="fas <%=statusIcon%>"></i>
                <%=st%>
              </span>
            </div>
            
            <div class="order-details">
              <div class="detail-item">
                <span class="detail-label">Người nhận</span>
                <span class="detail-value">
                  <i class="fas fa-user"></i> <%=o.getCustomerName()%>
                </span>
              </div>
              
              <div class="detail-item">
                <span class="detail-label">Số điện thoại</span>
                <span class="detail-value">
                  <i class="fas fa-phone"></i> <%=o.getPhone()%>
                </span>
              </div>
              
              <div class="detail-item">
                <span class="detail-label">Tổng tiền</span>
                <span class="detail-value order-total">
                  <%=nf.format(o.getTotal())%> ₫
                </span>
              </div>
            </div>
          </div>
        <% } %>
      </div>
    <% } %>
  </div>
</div>
</body>
</html>
