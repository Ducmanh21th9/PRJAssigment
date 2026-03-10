package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import util.EmailUtil;

public class NewsletterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Lấy email người dùng nhập vào
        String email = request.getParameter("email");
        
        if (email != null && !email.isBlank()) {
            // Gọi hàm gửi email
            boolean isSent = EmailUtil.sendWelcomeEmail(email.trim());
            
            if (isSent) {
                // Nếu muốn lưu email vào Database, bạn có thể gọi DAO ở đây
                System.out.println("Đã gửi email thành công tới: " + email);
            } else {
                System.out.println("Lỗi khi gửi email tới: " + email);
            }
        }
        
        // Gửi xong thì load lại trang chủ
        // Thêm tham số ?subscribed=true lên URL để tí nữa dùng JS báo thành công
        response.sendRedirect(request.getContextPath() + "/home?subscribed=true#newsletter");
    }
}