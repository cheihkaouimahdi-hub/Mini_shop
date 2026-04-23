package com.example.minishop.model;

import com.example.minishop.entity.Product;
import com.example.minishop.util.PriceCalculator;
import java.io.Serializable;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class Cart implements Serializable {

    private static final long serialVersionUID = 1L;

    private final Map<Long, CartItem> items = new LinkedHashMap<>();

    public void addProduct(Product product, int quantity) {
        CartItem existingItem = items.get(product.getId());
        if (existingItem == null) {
            items.put(product.getId(), new CartItem(product, quantity));
            return;
        }
        existingItem.setQuantity(existingItem.getQuantity() + quantity);
    }

    public void updateQuantity(Long productId, int quantity) {
        if (quantity <= 0) {
            removeProduct(productId);
            return;
        }
        CartItem cartItem = items.get(productId);
        if (cartItem != null) {
            cartItem.setQuantity(quantity);
        }
    }

    public void removeProduct(Long productId) {
        items.remove(productId);
    }

    public void clear() {
        items.clear();
    }

    public List<CartItem> getItems() {
        return new ArrayList<>(items.values());
    }

    public boolean isEmpty() {
        return items.isEmpty();
    }

    public int getTotalItems() {
        int totalItems = 0;
        for (CartItem item : items.values()) {
            totalItems += item.getQuantity();
        }
        return totalItems;
    }

    public BigDecimal getTotalAmount() {
        return PriceCalculator.calculateCartTotal(items.values());
    }
}
