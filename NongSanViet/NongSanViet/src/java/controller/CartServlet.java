package controller;

import dao.ProductDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import model.Product;
import model.cart.Cart;
import model.cart.CartItem;

import java.io.IOException;

public class CartServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
    }

    private Cart getCart(HttpServletRequest req) {
        HttpSession session = req.getSession(true);
        Cart cart = (Cart) session.getAttribute("CART");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("CART", cart);
        }
        return cart;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/cart.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action"); // add/update/remove/clear
        if (action == null) action = "add";

        Cart cart = getCart(req);

        // CLEAR
        if ("clear".equalsIgnoreCase(action)) {
            cart.clear();
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        // đọc param an toàn
        int productId;
        double qtyKg;

        try {
            productId = Integer.parseInt(req.getParameter("productId"));
            qtyKg = Double.parseDouble(req.getParameter("quantityKg"));
        } catch (Exception e) {
            // param lỗi -> quay về products
            resp.sendRedirect(req.getContextPath() + "/products");
            return;
        }

        // REMOVE
        if ("remove".equalsIgnoreCase(action)) {
            cart.remove(productId);
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        // ADD / UPDATE
        Product p = productDAO.getById(productId);
        if (p == null) {
            resp.sendRedirect(req.getContextPath() + "/products");
            return;
        }

        // guard
        if (qtyKg <= 0) qtyKg = 1;

        cart.addOrUpdate(productId, new CartItem(p, qtyKg));

        // ✅ Nếu add: không nhảy vào giỏ, quay lại trang trước + flash message
        if ("add".equalsIgnoreCase(action)) {
            req.getSession().setAttribute(
                    "FLASH_SUCCESS",
                    "Đã thêm \"" + p.getName() + "\" (" + qtyKg + " kg) vào giỏ hàng. Bạn có thể tiếp tục mua sắm!"
            );

            String back = req.getHeader("Referer");
            if (back == null || back.isBlank()) {
                back = req.getContextPath() + "/products";
            }
            resp.sendRedirect(back);
            return;
        }

        // ✅ update: ở lại giỏ hàng
        resp.sendRedirect(req.getContextPath() + "/cart");
    }
}