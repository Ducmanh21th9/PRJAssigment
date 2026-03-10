package bean;

import java.io.Serializable;
import java.util.regex.Pattern;

/**
 * Utility JavaBean cho validation
 * Có thể sử dụng trong JSP hoặc Servlet
 */
public class ValidationUtils implements Serializable {
    private static final long serialVersionUID = 1L;

    // Regex patterns
    private static final Pattern EMAIL_PATTERN = Pattern.compile(
        "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
    );
    
    private static final Pattern PHONE_PATTERN = Pattern.compile(
        "^(0|\\+84)(\\s|\\.)?((3[2-9])|(5[689])|(7[06-9])|(8[1-689])|(9[0-46-9]))(\\d)(\\s|\\.)?(\\d{3})(\\s|\\.)?(\\d{3})$"
    );
    
    private static final Pattern USERNAME_PATTERN = Pattern.compile(
        "^[a-zA-Z0-9_]{3,20}$"
    );

    // No-argument constructor
    public ValidationUtils() {}

    /**
     * Validate email
     */
    public boolean isValidEmail(String email) {
        if (email == null || email.trim().isEmpty()) return false;
        return EMAIL_PATTERN.matcher(email.trim()).matches();
    }

    /**
     * Validate phone number (Vietnam)
     */
    public boolean isValidPhone(String phone) {
        if (phone == null || phone.trim().isEmpty()) return false;
        return PHONE_PATTERN.matcher(phone.trim()).matches();
    }

    /**
     * Validate username
     */
    public boolean isValidUsername(String username) {
        if (username == null || username.trim().isEmpty()) return false;
        return USERNAME_PATTERN.matcher(username.trim()).matches();
    }

    /**
     * Validate password strength
     */
    public boolean isStrongPassword(String password) {
        if (password == null || password.length() < 6) return false;
        
        boolean hasUpper = password.matches(".*[A-Z].*");
        boolean hasLower = password.matches(".*[a-z].*");
        boolean hasDigit = password.matches(".*\\d.*");
        
        return hasUpper && hasLower && hasDigit;
    }

    /**
     * Check if string is empty or null
     */
    public boolean isEmpty(String text) {
        return text == null || text.trim().isEmpty();
    }

    /**
     * Check if string is not empty
     */
    public boolean isNotEmpty(String text) {
        return !isEmpty(text);
    }

    /**
     * Check if number is positive
     */
    public boolean isPositive(double number) {
        return number > 0;
    }

    /**
     * Check if number is in range
     */
    public boolean isInRange(double number, double min, double max) {
        return number >= min && number <= max;
    }

    /**
     * Validate required field
     */
    public String validateRequired(String value, String fieldName) {
        if (isEmpty(value)) {
            return fieldName + " không được để trống";
        }
        return null;
    }

    /**
     * Validate email field
     */
    public String validateEmail(String email) {
        if (isEmpty(email)) {
            return "Email không được để trống";
        }
        if (!isValidEmail(email)) {
            return "Email không hợp lệ";
        }
        return null;
    }

    /**
     * Validate phone field
     */
    public String validatePhone(String phone) {
        if (isEmpty(phone)) {
            return "Số điện thoại không được để trống";
        }
        if (!isValidPhone(phone)) {
            return "Số điện thoại không hợp lệ";
        }
        return null;
    }

    /**
     * Validate username field
     */
    public String validateUsername(String username) {
        if (isEmpty(username)) {
            return "Username không được để trống";
        }
        if (!isValidUsername(username)) {
            return "Username chỉ chứa chữ, số, gạch dưới và từ 3-20 ký tự";
        }
        return null;
    }

    /**
     * Validate password field
     */
    public String validatePassword(String password) {
        if (isEmpty(password)) {
            return "Mật khẩu không được để trống";
        }
        if (password.length() < 6) {
            return "Mật khẩu phải có ít nhất 6 ký tự";
        }
        return null;
    }
}
