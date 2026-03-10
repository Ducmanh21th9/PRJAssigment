package controller.member;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

import java.io.IOException;

public class ProfileServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        User u = (session != null) ? (User) session.getAttribute("authUser") : null;
        if (u == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        req.getRequestDispatcher("/member/profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        User u = (session != null) ? (User) session.getAttribute("authUser") : null;
        if (u == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");

        if (fullName == null || fullName.isBlank() || email == null || email.isBlank()) {
            req.setAttribute("error", "Vui lòng nhập đầy đủ họ tên và email.");
            req.getRequestDispatcher("/member/profile.jsp").forward(req, resp);
            return;
        }

        fullName = fullName.trim();
        email = email.trim();

        boolean ok = userDAO.updateProfile(u.getUserId(), fullName, email);
        if (!ok) {
            req.setAttribute("error", "Email này đã được sử dụng bởi tài khoản khác.");
            req.getRequestDispatcher("/member/profile.jsp").forward(req, resp);
            return;
        }

        // cập nhật lại thông tin trong session
        u.setFullName(fullName);
        u.setEmail(email);
        session.setAttribute("authUser", u);
        session.setAttribute("MEMBER_FLASH", "Đã cập nhật hồ sơ thành công.");

        resp.sendRedirect(req.getContextPath() + "/member/profile");
    }
}

