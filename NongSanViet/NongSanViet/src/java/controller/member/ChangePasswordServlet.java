package controller.member;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

import java.io.IOException;

public class ChangePasswordServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/member/change-password.jsp").forward(req, resp);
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

        String current = req.getParameter("currentPassword");
        String password = req.getParameter("newPassword");
        String confirm = req.getParameter("confirmPassword");

        if (current == null || current.isBlank()
                || password == null || password.isBlank()
                || confirm == null || confirm.isBlank()) {
            req.setAttribute("error", "Vui lòng nhập đầy đủ các trường.");
            req.getRequestDispatcher("/member/change-password.jsp").forward(req, resp);
            return;
        }

        if (!password.equals(confirm)) {
            req.setAttribute("error", "Mật khẩu mới nhập lại không khớp.");
            req.getRequestDispatcher("/member/change-password.jsp").forward(req, resp);
            return;
        }

        if (password.length() < 6) {
            req.setAttribute("error", "Mật khẩu mới cần tối thiểu 6 ký tự.");
            req.getRequestDispatcher("/member/change-password.jsp").forward(req, resp);
            return;
        }

        // kiểm tra mật khẩu hiện tại bằng hàm login
        User check = userDAO.login(u.getUsername(), current);
        if (check == null) {
            req.setAttribute("error", "Mật khẩu hiện tại không đúng.");
            req.getRequestDispatcher("/member/change-password.jsp").forward(req, resp);
            return;
        }

        boolean ok = userDAO.updatePassword(u.getUserId(), password);
        if (!ok) {
            req.setAttribute("error", "Không thể cập nhật mật khẩu. Vui lòng thử lại sau.");
            req.getRequestDispatcher("/member/change-password.jsp").forward(req, resp);
            return;
        }

        session.setAttribute("MEMBER_FLASH", "Đã đổi mật khẩu thành công.");
        resp.sendRedirect(req.getContextPath() + "/member/home");
    }
}

