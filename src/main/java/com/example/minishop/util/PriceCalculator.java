package com.example.minishop.util;

import com.example.minishop.model.CartItem;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Collection;

public final class PriceCalculator {

    private PriceCalculator() {
    }

    public static BigDecimal calculateItemSubtotal(BigDecimal unitPrice, int quantity) {
        return normalize(unitPrice.multiply(BigDecimal.valueOf(quantity)));
    }

    public static BigDecimal calculateCartTotal(Collection<CartItem> items) {
        BigDecimal total = BigDecimal.ZERO;
        for (CartItem item : items) {
            total = total.add(item.getSubtotal());
        }
        return normalize(total);
    }

    public static BigDecimal normalize(BigDecimal amount) {
        return amount.setScale(2, RoundingMode.HALF_UP);
    }
}
