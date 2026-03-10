package model;

import java.io.Serializable;
import java.text.NumberFormat;
import java.util.Locale;

/**
 * JavaBean cho OrderItem (Chi tiết đơn hàng)
 * Tuân thủ JavaBean conventions
 */
public class OrderItem implements Serializable {
    private static final long serialVersionUID = 1L;

    private int orderItemId;
    private int orderId;
    private int productId;
    private String productName;
    private double unitPrice;
    private double quantityKg;
    private double lineTotal;

    // No-argument constructor (required for JavaBean)
    public OrderItem() {}

    // Constructor with parameters for convenience
    public OrderItem(int productId, String productName, double unitPrice, double quantityKg) {
        this.productId = productId;
        this.productName = productName;
        this.unitPrice = unitPrice;
        this.quantityKg = quantityKg;
        this.lineTotal = unitPrice * quantityKg;
    }

    // Getters and Setters
    public int getOrderItemId() {
        return orderItemId;
    }

    public void setOrderItemId(int orderItemId) {
        this.orderItemId = orderItemId;
    }

    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public double getUnitPrice() {
        return unitPrice;
    }

    public void setUnitPrice(double unitPrice) {
        this.unitPrice = unitPrice;
    }

    public double getQuantityKg() {
        return quantityKg;
    }

    public void setQuantityKg(double quantityKg) {
        this.quantityKg = quantityKg;
    }

    public double getLineTotal() {
        return lineTotal;
    }

    public void setLineTotal(double lineTotal) {
        this.lineTotal = lineTotal;
    }

    // Helper methods (computed properties)
    public String getFormattedUnitPrice() {
        return formatCurrency(unitPrice);
    }

    public String getFormattedQuantityKg() {
        NumberFormat nf = NumberFormat.getInstance(new Locale("vi", "VN"));
        return nf.format(quantityKg) + " kg";
    }

    public String getFormattedLineTotal() {
        return formatCurrency(lineTotal);
    }

    private String formatCurrency(double amount) {
        NumberFormat nf = NumberFormat.getInstance(new Locale("vi", "VN"));
        return nf.format(amount) + "đ";
    }

    // Recalculate line total
    public void calculateLineTotal() {
        this.lineTotal = this.unitPrice * this.quantityKg;
    }
}
