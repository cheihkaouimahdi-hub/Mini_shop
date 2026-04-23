package com.example.minishop.controller;

import com.example.minishop.service.CartService;
import com.example.minishop.service.ProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "ProductServlet", urlPatterns = {"/products"})
public class ProductServlet extends HttpServlet {

    private final ProductService productService = new ProductService();
    private final CartService cartService = new CartService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("products", productService.getAllProducts());
            request.setAttribute("cartItemCount", cartService.getCart(request.getSession()).getTotalItems());
            request.getRequestDispatcher("/index.jsp").forward(request, response);
        } catch (RuntimeException ex) {
            request.setAttribute("errorMessage", ex.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}
