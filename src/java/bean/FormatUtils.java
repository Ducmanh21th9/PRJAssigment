package bean;

import java.io.Serializable;
import java.text.NumberFormat;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

/**
 * Utility JavaBean cho formatting
 * Có thể sử dụng trong JSP với <jsp:useBean>
 */
public class FormatUtils implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private static final NumberFormat VN_CURRENCY = NumberFormat.getInstance(new Locale("vi", "VN"));
    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    private static final DateTimeFormatter DATETIME_FORMATTER = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    // No-argument constructor
    public FormatUtils() {}

    /**
     * Format số tiền theo định dạng Việt Nam
     */
    public String formatCurrency(double amount) {
        return VN_CURRENCY.format(amount) + "đ";
    }

    /**
     * Format số lượng kg
     */
    public String formatKg(double kg) {
        return VN_CURRENCY.format(kg) + " kg";
    }

    /**
     * Format ngày
     */
    public String formatDate(LocalDate date) {
        if (date == null) return "";
        return date.format(DATE_FORMATTER);
    }

    /**
     * Format ngày giờ
     */
    public String formatDateTime(LocalDateTime dateTime) {
        if (dateTime == null) return "";
        return dateTime.format(DATETIME_FORMATTER);
    }

    /**
     * Format số với dấu phẩy
     */
    public String formatNumber(double number) {
        return VN_CURRENCY.format(number);
    }

    /**
     * Rút gọn text
     */
    public String truncate(String text, int maxLength) {
        if (text == null) return "";
        if (text.length() <= maxLength) return text;
        return text.substring(0, maxLength) + "...";
    }

    /**
     * Capitalize first letter
     */
    public String capitalize(String text) {
        if (text == null || text.isEmpty()) return text;
        return text.substring(0, 1).toUpperCase() + text.substring(1).toLowerCase();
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
}
