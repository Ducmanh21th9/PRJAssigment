<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.OrderDAO" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>Test Orders Page</title>
</head>
<body>
    <h1>Test Orders Debug Page</h1>
    
    <%
        try {
            out.println("<p>Starting test...</p>");
            
            OrderDAO orderDAO = new OrderDAO();
            out.println("<p>OrderDAO created successfully</p>");
            
            List<OrderDAO.OrderSummary> orders = orderDAO.getAllOrders();
            out.println("<p>Found " + orders.size() + " orders</p>");
            
            if (orders.isEmpty()) {
                out.println("<p style='color: orange;'>No orders in database. This is normal if you haven't created any orders yet.</p>");
                out.println("<p>To create test orders, please:</p>");
                out.println("<ol>");
                out.println("<li>Make sure the Orders table exists (run create_orders_tables.sql)</li>");
                out.println("<li>Go to the website and place an order through the checkout page</li>");
                out.println("</ol>");
            } else {
                out.println("<h2>Orders List:</h2>");
                out.println("<table border='1' cellpadding='10'>");
                out.println("<tr><th>Order ID</th><th>Customer</th><th>Phone</th><th>Total</th><th>Status</th></tr>");
                for (OrderDAO.OrderSummary o : orders) {
                    out.println("<tr>");
                    out.println("<td>" + o.getOrderId() + "</td>");
                    out.println("<td>" + o.getCustomerName() + "</td>");
                    out.println("<td>" + o.getPhone() + "</td>");
                    out.println("<td>" + o.getTotal() + "</td>");
                    out.println("<td>" + o.getStatus() + "</td>");
                    out.println("</tr>");
                }
                out.println("</table>");
            }
            
            out.println("<p style='color: green;'><strong>✓ Test completed successfully!</strong></p>");
            
        } catch (Exception e) {
            out.println("<p style='color: red;'><strong>ERROR:</strong> " + e.getMessage() + "</p>");
            out.println("<pre>");
            e.printStackTrace(new java.io.PrintWriter(out));
            out.println("</pre>");
        }
    %>
    
    <hr>
    <p><a href="${pageContext.request.contextPath}/admin/orders">Go to Admin Orders Page</a></p>
    <p><a href="${pageContext.request.contextPath}/admin/dashboard">Back to Dashboard</a></p>
</body>
</html>
