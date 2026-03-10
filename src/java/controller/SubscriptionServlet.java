package controller;

import dao.SubscriptionDAO;
import dao.UserDAO;
import enums.SubscriptionTier;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

import java.io.IOException;
import java.time.LocalDate;

/**
 * Servlet xử lý luồng xem gói và nâng cấp subscription.
 *
 * Payment hiện tại chỉ là mock (ghi nhận subscription, không tích hợp cổng thanh toán thực).
 */
public class SubscriptionServlet extends HttpServlet {

    private SubscriptionDAO subscriptionDAO;
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        subscriptionDAO = new SubscriptionDAO();
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/subscription/plans".equals(path)) {
            req.getRequestDispatcher("/subscription/plans.jsp").forward(req, resp);
        } else if ("/subscription/success".equals(path)) {
            req.getRequestDispatcher("/subscription/success.jsp").forward(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/subscription/upgrade".equals(path)) {
            handleUpgrade(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
        }
    }

    private void handleUpgrade(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("authUser");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String tierParam = req.getParameter("tier");
        SubscriptionTier targetTier = SubscriptionTier.fromString(tierParam);

        // FREE không cần xử lý riêng – coi như hạ về FREE là thao tác admin
        if (targetTier == SubscriptionTier.FREE) {
            session.setAttribute("MEMBER_FLASH", "Bạn đang sử dụng gói Miễn phí.");
            resp.sendRedirect(req.getContextPath() + "/subscription/plans");
            return;
        }

        // Đơn giản: set thời hạn 1 năm kể từ hôm nay
        LocalDate start = LocalDate.now();
        LocalDate end = start.plusYears(1);

        double price = (targetTier == SubscriptionTier.BASIC) ? 499_000 : 999_000;

        // Ghi vào bảng Subscriptions (lịch sử)
        subscriptionDAO.createSubscription(user.getUserId(), targetTier, start, end, price, "ACTIVE");

        // Cập nhật Users.SubscriptionTier, Start/EndDate
        userDAO.updateSubscriptionInfo(user.getUserId(), targetTier, start, end);

        // Cập nhật lại object trong session
        user.setSubscriptionTier(targetTier.name());
        user.setSubscriptionStartDate(start);
        user.setSubscriptionEndDate(end);

        session.setAttribute("MEMBER_FLASH", "Nâng cấp gói " + targetTier.name() + " thành công!");
        resp.sendRedirect(req.getContextPath() + "/subscription/success");
    }
}

