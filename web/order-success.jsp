<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Đặt hàng thành công</title>
  <style>
    body{font-family:Arial;background:#f6f7fb;margin:0}
    .box{max-width:640px;margin:60px auto;background:#fff;border:1px solid #eee;border-radius:14px;padding:18px}
    a{color:#2c5f2d;font-weight:bold;text-decoration:none}
  </style>
</head>
<body>
  <div class="box">
    <h2>Đặt hàng thành công 🎉</h2>
    <p>Mã đơn hàng: <b><%=request.getParameter("orderId")%></b></p>
    <p>Cảm ơn bạn đã mua hàng tại Nông Sản Việt!</p>
    <p><a href="<%=request.getContextPath()%>/products">Tiếp tục mua sắm →</a></p>
  </div>
</body>
</html>