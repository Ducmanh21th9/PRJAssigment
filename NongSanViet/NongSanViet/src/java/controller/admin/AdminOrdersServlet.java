package controller.admin;

import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

public class AdminOrdersServlet extends HttpServlet {

    private OrderDAO orderDAO;

    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            System.out.println("[AdminOrdersServlet] Starting doGet...");
            List<OrderDAO.OrderSummary> orders = orderDAO.getAllOrders();
            System.out.println("[AdminOrdersServlet] Found " + orders.size() + " orders");
            req.setAttribute("orders", orders);
            req.getRequestDispatcher("/admin/orders.jsp").forward(req, resp);
        } catch (Exception e) {
            System.err.println("[AdminOrdersServlet] ERROR: " + e.getMessage());
            e.printStackTrace();
            throw new ServletException("Error loading orders", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String ctx = req.getContextPath();

        try {
            int orderId = Integer.parseInt(req.getParameter("orderId"));
            String status = req.getParameter("status");
            orderDAO.updateStatus(orderId, status);
            req.getSession().setAttribute("ADMIN_FLASH", "Đã cập nhật trạng thái đơn hàng #" + orderId);
        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("ADMIN_FLASH_ERROR", "Lỗi khi cập nhật đơn hàng: " + e.getMessage());
        }

        resp.sendRedirect(ctx + "/admin/orders");
    }
}

