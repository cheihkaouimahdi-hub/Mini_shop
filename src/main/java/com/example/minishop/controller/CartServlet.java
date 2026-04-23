package com.example.minishop.controller;

import com.example.minishop.entity.Product;
import com.example.minishop.exception.ProductNotFoundException;
import com.example.minishop.service.CartService;
import com.example.minishop.service.ProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "CartServlet", urlPatterns = {"/cart"})
public class CartServlet extends HttpServlet {

    private final CartService cartService = new CartService();
    private final ProductService productService = new ProductService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("cart", cartService.getCart(request.getSession()));
        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String action = request.getParameter("action");

        try {
            if ("update".equalsIgnoreCase(action)) {
                handleUpdate(request, session);
            } else if ("remove".equalsIgnoreCase(action)) {
                handleRemove(request, session);
            } else if ("clear".equalsIgnoreCase(action)) {
                cartService.clearCart(session);
            } else {
                handleAdd(request, session);
            }
            response.sendRedirect(request.getContextPath() + "/cart");
        } catch (ProductNotFoundException | RuntimeException ex) {
            request.setAttribute("errorMessage", ex.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private void handleAdd(HttpServletRequest request, HttpSession session)
            throws ProductNotFoundException {
        Long productId = parseProductId(request);
        int quantity = parseQuantity(request, 1);
        Product product = productService.getProductById(productId);
        cartService.addToCart(session, product, quantity);
    }

    private void handleUpdate(HttpServletRequest request, HttpSession session) {
        Long productId = parseProductId(request);
        int quantity = parseQuantity(request, 0);
        cartService.updateCartItem(session, productId, quantity);
    }

    private void handleRemove(HttpServletRequest request, HttpSession session) {
        cartService.removeFromCart(session, parseProductId(request));
    }

    private Long parseProductId(HttpServletRequest request) {
        String value = request.getParameter("productId");
        try {
            return Long.valueOf(value);
        } catch (NumberFormatException ex) {
            throw new IllegalArgumentException("Invalid product identifier.");
        }
    }

    private int parseQuantity(HttpServletRequest request, int minValue) {
        String value = request.getParameter("quantity");
        if (value == null || value.isBlank()) {
            return Math.max(minValue, 1);
        }
        try {
            int quantity = Integer.parseInt(value);
            if (quantity < minValue) {
                throw new IllegalArgumentException("Quantity is invalid.");
            }
            return quantity;
        } catch (NumberFormatException ex) {
            throw new IllegalArgumentException("Quantity must be a number.");
        }
    }
}
