package com.example.minishop.controller;

import com.example.minishop.entity.Order;
import com.example.minishop.exception.CheckoutException;
import com.example.minishop.exception.EmptyCartException;
import com.example.minishop.service.CartService;
import com.example.minishop.service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "CheckoutServlet", urlPatterns = {"/checkout"})
public class CheckoutServlet extends HttpServlet {

    private final CartService cartService = new CartService();
    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        response.sendRedirect(request.getContextPath() + "/cart");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            Order order = orderService.checkout(
                    cartService.getCart(request.getSession()),
                    request.getParameter("customerName"),
                    request.getParameter("customerEmail"));

            request.getSession().setAttribute("lastOrder", order);
            cartService.clearCart(request.getSession());
            response.sendRedirect(request.getContextPath() + "/success.jsp");
        } catch (EmptyCartException | CheckoutException ex) {
            request.setAttribute("errorMessage", ex.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}
