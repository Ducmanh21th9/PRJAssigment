package model;

import java.io.Serializable;
import java.text.NumberFormat;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * JavaBean cho Order (Đơn hàng)
 * Tuân thủ JavaBean conventions:
 * - Implements Serializable
 * - Private fields với public getters/setters
 * - No-argument constructor
 */
public class Order implements Serializable {
    private static final long serialVersionUID = 1L;

    private int orderId;
    private Integer userId;  // NULL nếu khách vãng lai
    private String customerName;
    private String phone;
    private String address;
    private String pickupStore;
    private String shippingMethod;  // DELIVERY | PICKUP
    private String paymentMethod;   // COD | BANK | MOMO | ZALOPAY | CARD
    private String couponCode;
    private double subtotal;
    private double discountAmount;
    private double shippingFee;
    private double total;
    private String status;  // PENDING | PROCESSING | COMPLETED | CANCELLED
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    
    // Chi tiết đơn hàng
    private List<OrderItem> orderItems = new ArrayList<>();

    // No-argument constructor (required for JavaBean)
    public Order() {}

    // Getters and Setters
    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getPickupStore() {
        return pickupStore;
    }

    public void setPickupStore(String pickupStore) {
        this.pickupStore = pickupStore;
    }

    public String getShippingMethod() {
        return shippingMethod;
    }

    public void setShippingMethod(String shippingMethod) {
        this.shippingMethod = shippingMethod;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public String getCouponCode() {
        return couponCode;
    }

    public void setCouponCode(String couponCode) {
        this.couponCode = couponCode;
    }

    public double getSubtotal() {
        return subtotal;
    }

    public void setSubtotal(double subtotal) {
        this.subtotal = subtotal;
    }

    public double getDiscountAmount() {
        return discountAmount;
    }

    public void setDiscountAmount(double discountAmount) {
        this.discountAmount = discountAmount;
    }

    public double getShippingFee() {
        return shippingFee;
    }

    public void setShippingFee(double shippingFee) {
        this.shippingFee = shippingFee;
    }

    public double getTotal() {
        return total;
    }

    public void setTotal(double total) {
        this.total = total;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(LocalDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }

    public List<OrderItem> getOrderItems() {
        return orderItems;
    }

    public void setOrderItems(List<OrderItem> orderItems) {
        this.orderItems = orderItems;
    }

    // Helper methods (computed properties)
    public String getFormattedSubtotal() {
        return formatCurrency(subtotal);
    }

    public String getFormattedDiscountAmount() {
        return formatCurrency(discountAmount);
    }

    public String getFormattedShippingFee() {
        return formatCurrency(shippingFee);
    }

    public String getFormattedTotal() {
        return formatCurrency(total);
    }

    public String getFormattedCreatedAt() {
        if (createdAt == null) return "";
        return createdAt.format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm"));
    }

    public String getStatusLabel() {
        if (status == null) return "";
        switch (status) {
            case "PENDING": return "Chờ xử lý";
            case "PROCESSING": return "Đang xử lý";
            case "COMPLETED": return "Hoàn thành";
            case "CANCELLED": return "Đã hủy";
            default: return status;
        }
    }

    public String getStatusColor() {
        if (status == null) return "gray";
        switch (status) {
            case "PENDING": return "#f39c12";
            case "PROCESSING": return "#3498db";
            case "COMPLETED": return "#27ae60";
            case "CANCELLED": return "#e74c3c";
            default: return "gray";
        }
    }

    public String getShippingMethodLabel() {
        if (shippingMethod == null) return "";
        return "DELIVERY".equals(shippingMethod) ? "Giao hàng tận nơi" : "Nhận tại cửa hàng";
    }

    public String getPaymentMethodLabel() {
        if (paymentMethod == null) return "";
        switch (paymentMethod) {
            case "COD": return "Thanh toán khi nhận hàng";
            case "BANK": return "Chuyển khoản ngân hàng";
            case "MOMO": return "Ví MoMo";
            case "ZALOPAY": return "Ví ZaloPay";
            case "CARD": return "Thẻ tín dụng/ghi nợ";
            default: return paymentMethod;
        }
    }

    public boolean isDelivery() {
        return "DELIVERY".equals(shippingMethod);
    }

    public boolean isPickup() {
        return "PICKUP".equals(shippingMethod);
    }

    public int getItemCount() {
        return orderItems.size();
    }

    private String formatCurrency(double amount) {
        NumberFormat nf = NumberFormat.getInstance(new Locale("vi", "VN"));
        return nf.format(amount) + "đ";
    }
}
