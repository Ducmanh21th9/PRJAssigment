package model;

import enums.SubscriptionTier;

import java.io.Serializable;
import java.time.LocalDate;

/**
 * Lịch sử subscription của user.
 *
 * Không thay thế User, chỉ lưu các lần nâng cấp/hạ cấp.
 */
public class Subscription implements Serializable {
    private int subscriptionId;
    private int userId;
    private SubscriptionTier tier;
    private LocalDate startDate;
    private LocalDate endDate;
    private double price; // VNĐ
    private String status; // ACTIVE, EXPIRED, CANCELLED

    public int getSubscriptionId() {
        return subscriptionId;
    }

    public void setSubscriptionId(int subscriptionId) {
        this.subscriptionId = subscriptionId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public SubscriptionTier getTier() {
        return tier;
    }

    public void setTier(SubscriptionTier tier) {
        this.tier = tier;
    }

    public LocalDate getStartDate() {
        return startDate;
    }

    public void setStartDate(LocalDate startDate) {
        this.startDate = startDate;
    }

    public LocalDate getEndDate() {
        return endDate;
    }

    public void setEndDate(LocalDate endDate) {
        this.endDate = endDate;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public boolean isActive() {
        if (!"ACTIVE".equalsIgnoreCase(status)) {
            return false;
        }
        if (endDate == null) {
            return true;
        }
        return !endDate.isBefore(LocalDate.now());
    }
}

