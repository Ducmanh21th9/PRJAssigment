<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.OrderDAO" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Test Orders - Simple</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
            background: #f5f5f5;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
        }
        .success { color: green; font-weight: bold; }
        .error { color: red; font-weight: bold; }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background: #2c5f2d;
            color: white;
        }
        .empty {
            text-align: center;
            padding: 40px;
            color: #999;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🛒 Test Admin Orders Page</h1>
        <hr>
        
        <%
            try {
                out.println("<p>✓ JSP is loading...</p>");
                
                // Test 1: Create DAO
                OrderDAO orderDAO = new OrderDAO();
                out.println("<p class='success'>✓ OrderDAO created successfully</p>");
                
                // Test 2: Get orders
                List<OrderDAO.OrderSummary> orders = orderDAO.getAllOrders();
                out.println("<p class='success'>✓ Query executed successfully</p>");
                out.println("<p>Found <strong>" + orders.size() + "</strong> orders in database</p>");
                
                // Test 3: Display orders
                if (orders.isEmpty()) {
                    out.println("<div class='empty'>");
                    out.println("<h2>📦 Chưa có đơn hàng nào</h2>");
                    out.println("<p>Để tạo đơn hàng test:</p>");
                    out.println("<ol style='text-align: left; display: inline-block;'>");
                    out.println("<li>Đảm bảo đã chạy script <code>create_orders_tables.sql</code></li>");
                    out.println("<li>Đăng nhập với tài khoản user</li>");
                    out.println("<li>Thêm sản phẩm vào giỏ hàng</li>");
                    out.println("<li>Thanh toán (checkout)</li>");
                    out.println("</ol>");
                    out.println("</div>");
                } else {
                    out.println("<table>");
                    out.println("<thead>");
                    out.println("<tr>");
                    out.println("<th>Order ID</th>");
                    out.println("<th>Customer Name</th>");
                    out.println("<th>Phone</th>");
                    out.println("<th>Total</th>");
                    out.println("<th>Status</th>");
                    out.println("</tr>");
                    out.println("</thead>");
                    out.println("<tbody>");
                    
                    for (OrderDAO.OrderSummary order : orders) {
                        out.println("<tr>");
                        out.println("<td>#" + order.getOrderId() + "</td>");
                        out.println("<td>" + order.getCustomerName() + "</td>");
                        out.println("<td>" + order.getPhone() + "</td>");
                        out.println("<td>" + String.format("%,.0f", order.getTotal()) + "đ</td>");
                        out.println("<td>" + order.getStatus() + "</td>");
                        out.println("</tr>");
                    }
                    
                    out.println("</tbody>");
                    out.println("</table>");
                }
                
                out.println("<hr>");
                out.println("<p class='success'><strong>✓✓✓ ALL TESTS PASSED!</strong></p>");
                out.println("<p>Nếu trang này hiển thị OK, vấn đề có thể ở file orders.jsp chính</p>");
                
            } catch (Exception e) {
                out.println("<div class='error'>");
                out.println("<h2>❌ ERROR OCCURRED</h2>");
                out.println("<p><strong>Error Message:</strong> " + e.getMessage() + "</p>");
                out.println("<h3>Stack Trace:</h3>");
                out.println("<pre style='background: #f5f5f5; padding: 15px; overflow: auto;'>");
                e.printStackTrace(new java.io.PrintWriter(out));
                out.println("</pre>");
                out.println("</div>");
                
                out.println("<hr>");
                out.println("<h3>Possible Solutions:</h3>");
                out.println("<ol>");
                out.println("<li><strong>If error is about 'Invalid object name dbo.Orders':</strong>");
                out.println("   <ul>");
                out.println("   <li>Run the SQL script: <code>create_orders_tables.sql</code></li>");
                out.println("   <li>Make sure you're connected to the correct database</li>");
                out.println("   </ul>");
                out.println("</li>");
                out.println("<li><strong>If error is about connection:</strong>");
                out.println("   <ul>");
                out.println("   <li>Check DBUtil.java connection settings</li>");
                out.println("   <li>Make sure SQL Server is running</li>");
                out.println("   </ul>");
                out.println("</li>");
                out.println("</ol>");
            }
        %>
        
        <hr>
        <p>
            <a href="<%= request.getContextPath() %>/admin/orders" style="color: #2c5f2d; text-decoration: none; font-weight: bold;">
                → Go to Main Orders Page
            </a>
            &nbsp;|&nbsp;
            <a href="<%= request.getContextPath() %>/admin/dashboard" style="color: #2c5f2d; text-decoration: none; font-weight: bold;">
                ← Back to Dashboard
            </a>
        </p>
    </div>
</body>
</html>
