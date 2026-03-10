<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.cart.Cart"%>
<%@page import="model.cart.CartItem"%>
<%
  Cart cart = (Cart) session.getAttribute("CART");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Giỏ hàng</title>
  <style>
    body{
      font-family:'Inter',system-ui,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif;
      background:#f3f4f6;
      margin:0;
      color:#111827;
    }
    .wrap{max-width:1100px;margin:24px auto;padding:0 16px}
    h2{margin:0 0 8px;}
    .muted{color:#6b7280;font-size:14px;margin-bottom:16px;}
    a{color:#16a34a;text-decoration:none;font-weight:600}
    a:hover{text-decoration:underline;}

    .cart-layout{
      display:grid;
      grid-template-columns:minmax(0,2.2fr) minmax(0,1fr);
      gap:18px;
      align-items:flex-start;
    }
    .card{
      background:#ffffff;
      border-radius:16px;
      border:1px solid #e5e7eb;
      box-shadow:0 10px 25px rgba(15,23,42,0.08);
      padding:14px 16px;
    }
    table{width:100%;border-collapse:collapse;font-size:13px;margin-top:4px;}
    th,td{padding:10px 8px;border-bottom:1px solid #e5e7eb;text-align:left;vertical-align:middle;}
    th{
      background:#f9fafb;
      color:#6b7280;
      font-weight:600;
      font-size:12px;
      text-transform:uppercase;
      letter-spacing:.06em;
    }
    tr:last-child td{border-bottom:none;}
    tr:hover td{background:#f9fafb;}

    .product-name{font-weight:600;margin-bottom:4px;}
    .product-meta{font-size:12px;color:#6b7280;}

    .qty-input{
      width:90px;
      padding:8px;
      border:1px solid #d1d5db;
      border-radius:9px;
      font-size:13px;
    }
    .qty-input:focus{
      outline:none;
      border-color:#16a34a;
      box-shadow:0 0 0 1px #16a34a33;
    }

    .btn{
      padding:8px 11px;
      border-radius:999px;
      border:1px solid #d1d5db;
      background:#ffffff;
      cursor:pointer;
      font-size:12px;
      font-weight:600;
      color:#065f46;
    }
    .btn:hover{
      background:#16a34a;
      color:#ecfdf5;
      border-color:#16a34a;
    }
    .btn-danger{
      border-color:#f97373;
      color:#b91c1c;
      background:#fee2e2;
    }
    .btn-danger:hover{
      background:#ef4444;
      color:#fef2f2;
    }
    .btn-secondary{
      background:#ffffff;
      color:#111827;
    }
    .btn-secondary:hover{
      background:#e5e7eb;
      color:#111827;
    }
    .summary-row{
      display:flex;
      justify-content:space-between;
      margin:6px 0;
      font-size:14px;
    }
    .summary-row span.label{color:#6b7280;}
    .summary-row span.value{font-weight:600;}

    .summary-total{
      display:flex;
      justify-content:space-between;
      margin-top:10px;
      font-size:16px;
      font-weight:700;
      color:#065f46;
    }

    .actions-row{
      display:flex;
      gap:10px;
      margin-top:14px;
      flex-wrap:wrap;
    }
    .right{text-align:right}

    @media (max-width:900px){
      .cart-layout{
        grid-template-columns:1fr;
      }
    }
  </style>
</head>
<body>
<div class="wrap">
  <h2>Giỏ hàng</h2>
  <p class="muted">Kiểm tra lại sản phẩm và số lượng trước khi thanh toán.</p>
  <p><a href="<%=request.getContextPath()%>/products">← Tiếp tục mua sắm</a></p>

  <%
    if (cart == null || cart.isEmpty()) {
  %>
    <div class="card" style="margin-top:12px;">
      <p class="muted">Giỏ hàng của bạn đang trống.</p>
      <a class="btn" href="<%=request.getContextPath()%>/products">Bắt đầu mua hàng</a>
    </div>
  <%
    } else {
      double subtotal = cart.getSubtotal();
      double totalKg  = cart.getTotalKg();
  %>
    <div class="cart-layout">
      <div class="card">
        <table>
          <thead>
          <tr>
            <th>Sản phẩm</th>
            <th>Giá (VNĐ/kg)</th>
            <th>Số lượng (kg)</th>
            <th class="right">Thành tiền</th>
            <th></th>
          </tr>
          </thead>
          <tbody>
          <%
            for (CartItem ci : cart.getItems()) {
          %>
            <tr>
              <td>
                <div class="product-name"><%=ci.getProduct().getName()%></div>
                <div class="product-meta">Mã: #<%=ci.getProduct().getId()%></div>
              </td>
              <td><%=ci.getProduct().getFormattedPricePerKg()%></td>
              <td>
                <form method="post" action="<%=request.getContextPath()%>/cart" style="display:flex;gap:8px;align-items:center;">
                  <input type="hidden" name="action" value="update"/>
                  <input type="hidden" name="productId" value="<%=ci.getProduct().getId()%>"/>
                  <input class="qty-input" type="number" step="0.1" min="0.1" name="quantityKg" value="<%=ci.getQuantityKg()%>">
                  <button class="btn btn-secondary" type="submit">Cập nhật</button>
                </form>
              </td>
              <td class="right"><%=String.format("%,.0f", ci.getLineTotal())%> ₫</td>
              <td class="right">
                <form method="post" action="<%=request.getContextPath()%>/cart">
                  <input type="hidden" name="action" value="remove"/>
                  <input type="hidden" name="productId" value="<%=ci.getProduct().getId()%>"/>
                  <input type="hidden" name="quantityKg" value="0"/>
                  <button class="btn btn-danger" type="submit">Xóa</button>
                </form>
              </td>
            </tr>
          <%
            }
          %>
          </tbody>
        </table>
      </div>

      <div class="card">
        <h3 style="margin:0 0 10px;">Tóm tắt đơn hàng</h3>
        <div class="summary-row">
          <span class="label">Tổng khối lượng</span>
          <span class="value"><%=String.format("%,.1f", totalKg)%> kg</span>
        </div>
        <div class="summary-row">
          <span class="label">Tạm tính</span>
          <span class="value"><%=String.format("%,.0f", subtotal)%> ₫</span>
        </div>
        <div class="summary-row">
          <span class="label">Phí vận chuyển (ước tính)</span>
          <span class="value">Tính ở bước thanh toán</span>
        </div>

        <div class="summary-total">
          <span>Tổng cộng</span>
          <span><%=String.format("%,.0f", subtotal)%> ₫</span>
        </div>

        <div class="actions-row">
          <form method="post" action="<%=request.getContextPath()%>/cart">
            <input type="hidden" name="action" value="clear"/>
            <button class="btn btn-secondary" type="submit">Xóa hết giỏ hàng</button>
          </form>
          <a class="btn" href="<%=request.getContextPath()%>/checkout">Tiến hành thanh toán</a>
        </div>
      </div>
    </div>
  <%
    }
  %>
</div>
</body>
</html>