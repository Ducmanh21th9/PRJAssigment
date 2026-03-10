package controller;

import dao.CouponDAO;
import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import model.User;
import model.cart.Cart;

import java.io.IOException;

public class CheckoutServlet extends HttpServlet {

    private CouponDAO couponDAO;
    private OrderDAO orderDAO;

    @Override
    public void init() throws ServletException {
        couponDAO = new CouponDAO();
        orderDAO = new OrderDAO();
    }

    private Cart getCart(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        return session == null ? null : (Cart) session.getAttribute("CART");
    }

    private long calcShippingFee(double totalKg) {
        if (totalKg <= 150) return 0;
        double extra = totalKg - 150;
        long blocks = (long) Math.ceil(extra / 10.0);
        return blocks * 20000L; // 20k mỗi 10kg vượt
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Cart cart = getCart(req);
        if (cart == null || cart.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        double totalKg = cart.getTotalKg();
        long shippingFee = calcShippingFee(totalKg);

        req.setAttribute("subtotal", cart.getSubtotal());
        req.setAttribute("totalKg", totalKg);
        req.setAttribute("shippingFee", shippingFee);
        req.getRequestDispatcher("/checkout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Cart cart = getCart(req);
        if (cart == null || cart.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        String customerName = req.getParameter("customerName");
        String phone = req.getParameter("phone");
        String shippingMethod = req.getParameter("shippingMethod"); // DELIVERY | PICKUP
        String paymentMethod = req.getParameter("paymentMethod");   // COD | BANK | MOMO | ZALOPAY | CARD
        String address = req.getParameter("address");
        String pickupStore = req.getParameter("pickupStore");
        String coupon = req.getParameter("coupon");

        double subtotal = cart.getSubtotal();
        double totalKg = cart.getTotalKg();
        long shippingFee = calcShippingFee(totalKg);

        double discount = 0;
        if (coupon != null && !coupon.isBlank()) {
            CouponDAO.Coupon c = couponDAO.getValidCoupon(coupon.trim(), subtotal);
            if (c != null) {
                if ("PERCENT".equalsIgnoreCase(c.type())) {
                    discount = subtotal * (c.value() / 100.0);
                    if (c.maxDiscount() != null) discount = Math.min(discount, c.maxDiscount());
                } else { // FIXED
                    discount = c.value();
                }
                discount = Math.min(discount, subtotal);
            } else {
                req.setAttribute("couponError", "Mã giảm giá không hợp lệ hoặc chưa đủ điều kiện.");
            }
        }

        double total = subtotal - discount + shippingFee;

        try {
            // lấy userId từ session authUser (nếu người dùng đã đăng nhập)
            HttpSession session = req.getSession(false);
            User auth = (session != null) ? (User) session.getAttribute("authUser") : null;
            Integer userId = (auth != null ? auth.getUserId() : null);

            // validate shippingMethod fields
            if ("DELIVERY".equalsIgnoreCase(shippingMethod)) {
                if (address == null || address.isBlank()) {
                    req.setAttribute("error", "Vui lòng nhập địa chỉ giao hàng.");
                    doGet(req, resp);
                    return;
                }
                pickupStore = null;
            } else { // PICKUP
                if (pickupStore == null || pickupStore.isBlank()) {
                    req.setAttribute("error", "Vui lòng chọn cửa hàng nhận hàng.");
                    doGet(req, resp);
                    return;
                }
                address = null;
            }

            int orderId = orderDAO.createOrderAndDecreaseStock(
                    userId,
                    customerName,
                    phone,
                    address,
                    pickupStore,
                    shippingMethod,
                    paymentMethod,
                    (coupon == null ? null : coupon.trim()),
                    subtotal,
                    discount,
                    shippingFee,
                    total,
                    cart
            );

            // clear cart
            req.getSession().removeAttribute("CART");

            resp.sendRedirect(req.getContextPath() + "/order-success.jsp?orderId=" + orderId);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Thanh toán thất bại: " + e.getMessage());
            doGet(req, resp);
        }
    }
}