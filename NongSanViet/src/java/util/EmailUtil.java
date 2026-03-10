package util;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;
import java.util.Properties;

public class EmailUtil {
    
    // Thay bằng email thật của bạn
    private static final String MY_EMAIL = "vohoanglong1612006@gmail.com"; 
    
    // ĐÂY LÀ MẬT KHẨU ỨNG DỤNG (App Password) CỦA GMAIL, KHÔNG PHẢI MẬT KHẨU ĐĂNG NHẬP GMAIL!
    private static final String MY_PASSWORD = "rhbzbxcowxcgrbyd"; 

    public static boolean sendWelcomeEmail(String toEmail) {
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.ssl.trust", "smtp.gmail.com");
        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(MY_EMAIL, MY_PASSWORD);
            }
        });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(MY_EMAIL, "Nông Sản Việt"));
            message.setRecipient(Message.RecipientType.TO, new InternetAddress(toEmail));
            message.setSubject("Cảm ơn bạn đã đăng ký nhận tin từ Nông Sản Việt!");
            
            // Nội dung email (có thể viết mã HTML cho đẹp)
            String htmlContent = "<h2>Chào mừng đến với Nông Sản Việt!</h2>"
                    + "<p>Cảm ơn bạn đã đăng ký. Chúng tôi sẽ gửi cho bạn những thông tin mới nhất về mùa vụ và các chương trình ưu đãi hấp dẫn.</p>"
                    + "<p>Trân trọng,<br>Đội ngũ Nông Sản Việt.</p>";
            
            message.setContent(htmlContent, "text/html; charset=UTF-8");

            Transport.send(message);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}