package controller.admin;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User;

import java.io.IOException;
import java.util.List;

public class AdminMembersServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<User> users = userDAO.getAllUsers();
        req.setAttribute("users", users);
        req.getRequestDispatcher("/admin/members.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String ctx = req.getContextPath();

        try {
            int userId = Integer.parseInt(req.getParameter("userId"));
            boolean active = Boolean.parseBoolean(req.getParameter("active"));
            userDAO.updateActive(userId, active);
            String msg = active ? "Đã mở khóa tài khoản #" + userId : "Đã khóa tài khoản #" + userId;
            req.getSession().setAttribute("ADMIN_FLASH", msg);
        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("ADMIN_FLASH_ERROR", "Lỗi khi cập nhật thành viên: " + e.getMessage());
        }

        resp.sendRedirect(ctx + "/admin/members");
    }
}

