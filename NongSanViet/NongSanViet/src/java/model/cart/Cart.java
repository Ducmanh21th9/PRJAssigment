package model.cart;

import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.Map;

public class Cart {
    private final Map<Integer, CartItem> items = new LinkedHashMap<>();

    public Collection<CartItem> getItems() {
        return items.values();
    }

    public void addOrUpdate(int productId, CartItem item) {
        items.put(productId, item);
    }

    public void remove(int productId) {
        items.remove(productId);
    }

    public boolean isEmpty() {
        return items.isEmpty();
    }

    public double getTotalKg() {
        return items.values().stream().mapToDouble(CartItem::getQuantityKg).sum();
    }

    public double getSubtotal() {
        return items.values().stream().mapToDouble(CartItem::getLineTotal).sum();
    }

    public void clear() {
        items.clear();
    }
}