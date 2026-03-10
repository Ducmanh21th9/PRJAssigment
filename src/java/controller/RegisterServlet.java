package controller;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

import java.io.IOException;
import java.util.regex.Pattern;

public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO;
    private static final Pattern EMAIL_PATTERN = Pattern.compile(
        "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
    );
    private static final Pattern USERNAME_PATTERN = Pattern.compile("^[a-zA-Z0-9_]{3,20}$");

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirm = req.getParameter("confirmPassword");

        // Giữ lại dữ liệu đã nhập
        req.setAttribute("username", username);
        req.setAttribute("fullName", fullName);
        req.setAttribute("email", email);

        // Kiểm tra các trường bắt buộc
        if (username == null || username.isBlank()
                || fullName == null || fullName.isBlank()
                || email == null || email.isBlank()
                || password == null || password.isBlank()
                || confirm == null || confirm.isBlank()) {
            req.setAttribute("error", "Vui lòng nhập đầy đủ thông tin.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        username = username.trim();
        fullName = fullName.trim();
        email = email.trim();

        // Validate username format
        if (!USERNAME_PATTERN.matcher(username).matches()) {
            req.setAttribute("error", "Username chỉ được chứa chữ, số và gạch dưới (3-20 ký tự).");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        // Validate email format
        if (!EMAIL_PATTERN.matcher(email).matches()) {
            req.setAttribute("error", "Email không hợp lệ.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        // Validate password length
        if (password.length() < 6) {
            req.setAttribute("error", "Mật khẩu cần tối thiểu 6 ký tự.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        // Validate password match
        if (!password.equals(confirm)) {
            req.setAttribute("error", "Mật khẩu nhập lại không khớp.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        // Kiểm tra username hoặc email đã tồn tại
        if (userDAO.existsByUsernameOrEmail(username, email)) {
            req.setAttribute("error", "Username hoặc Email đã tồn tại trong hệ thống.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        // Tạo tài khoản mới
        userDAO.createMember(username, fullName, email, password);

        // Tự động đăng nhập sau khi đăng ký thành công
        User u = userDAO.login(username, password);
        if (u != null) {
            HttpSession session = req.getSession(true);
            session.setAttribute("authUser", u);
            session.setAttribute("successMessage", "Đăng ký thành công! Chào mừng bạn đến với Nông Sản Việt.");
            resp.sendRedirect(req.getContextPath() + "/member/home");
        } else {
            // Fallback: chuyển về trang login với thông báo
            req.getSession().setAttribute("successMessage", "Đăng ký thành công! Vui lòng đăng nhập.");
            resp.sendRedirect(req.getContextPath() + "/login");
        }
    }
}

