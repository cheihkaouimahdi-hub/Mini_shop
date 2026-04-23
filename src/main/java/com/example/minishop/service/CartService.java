package com.example.minishop.service;

import com.example.minishop.entity.Product;
import com.example.minishop.model.Cart;
import jakarta.servlet.http.HttpSession;

public class CartService {

    public static final String CART_SESSION_KEY = "cart";

    public Cart getCart(HttpSession session) {
        Cart cart = (Cart) session.getAttribute(CART_SESSION_KEY);
        if (cart == null) {
            cart = new Cart();
            session.setAttribute(CART_SESSION_KEY, cart);
        }
        return cart;
    }

    public void addToCart(HttpSession session, Product product, int quantity) {
        if (quantity <= 0) {
            throw new IllegalArgumentException("Quantity must be at least 1.");
        }
        getCart(session).addProduct(product, quantity);
    }

    public void updateCartItem(HttpSession session, Long productId, int quantity) {
        getCart(session).updateQuantity(productId, quantity);
    }

    public void removeFromCart(HttpSession session, Long productId) {
        getCart(session).removeProduct(productId);
    }

    public void clearCart(HttpSession session) {
        getCart(session).clear();
    }
}
