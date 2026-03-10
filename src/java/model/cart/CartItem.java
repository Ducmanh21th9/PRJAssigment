package model.cart;

import model.Product;

public class CartItem {
    private Product product;
    private double quantityKg;

    public CartItem(Product product, double quantityKg) {
        this.product = product;
        this.quantityKg = quantityKg;
    }

    public Product getProduct() { return product; }
    public void setProduct(Product product) { this.product = product; }

    public double getQuantityKg() { return quantityKg; }
    public void setQuantityKg(double quantityKg) { this.quantityKg = quantityKg; }

    public double getLineTotal() {
        return product.getPrice() * quantityKg;
    }
}