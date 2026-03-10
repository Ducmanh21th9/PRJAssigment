package model;

import java.io.Serializable;
import java.time.LocalDate;

/**
 * Core authenticated user information.
 *
 * ĐÃ MỞ RỘNG: thêm thông tin subscription nhưng
 * vẫn giữ nguyên các field cũ để không phá vỡ code hiện tại.
 */
public class User implements Serializable {
    private int userId;
    private String username;
    private String fullName;
    private String email;
    private String role;
    private boolean active;

    // Subscription fields (Phase 1 - Subscription Foundation)
    // Lưu ở dạng String/Date để tương thích DB hiện tại.
    private String subscriptionTier;          // FREE, BASIC, PREMIUM
    private LocalDate subscriptionStartDate;  // ngày bắt đầu gói hiện tại
    private LocalDate subscriptionEndDate;    // ngày hết hạn gói hiện tại

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public boolean isActive() { return active; }
    public void setActive(boolean active) { this.active = active; }

    // --- Subscription getters/setters ---

    public String getSubscriptionTier() {
        // Mặc định FREE nếu chưa có dữ liệu
        return (subscriptionTier == null || subscriptionTier.isBlank())
                ? "FREE"
                : subscriptionTier;
    }

    public void setSubscriptionTier(String subscriptionTier) {
        this.subscriptionTier = subscriptionTier;
    }

    public LocalDate getSubscriptionStartDate() {
        return subscriptionStartDate;
    }

    public void setSubscriptionStartDate(LocalDate subscriptionStartDate) {
        this.subscriptionStartDate = subscriptionStartDate;
    }

    public LocalDate getSubscriptionEndDate() {
        return subscriptionEndDate;
    }

    public void setSubscriptionEndDate(LocalDate subscriptionEndDate) {
        this.subscriptionEndDate = subscriptionEndDate;
    }

    // --- Convenience helpers cho JSP/logic quyền truy cập ---

    /**
     * Kiểm tra gói còn hiệu lực tại thời điểm hiện tại.
     * FREE luôn được xem là active.
     */
    public boolean isSubscriptionActive() {
        String tier = getSubscriptionTier();
        if ("FREE".equalsIgnoreCase(tier)) {
            return true;
        }
        if (subscriptionEndDate == null) {
            return false;
        }
        return !subscriptionEndDate.isBefore(LocalDate.now());
    }

    /**
     * Dùng cho hiển thị thân thiện trên UI.
     */
    public String getSubscriptionTierLabel() {
        String tier = getSubscriptionTier().toUpperCase();
        return switch (tier) {
            case "BASIC" -> "Gói Cơ Bản (499k)";
            case "PREMIUM" -> "Gói Chuyên Nghiệp (999k)";
            default -> "Gói Miễn Phí";
        };
    }
}