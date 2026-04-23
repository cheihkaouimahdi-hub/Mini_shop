package com.example.minishop.service;

import com.example.minishop.dao.OrderDAO;
import com.example.minishop.dao.OrderDAOImpl;
import com.example.minishop.entity.Order;
import com.example.minishop.entity.OrderItem;
import com.example.minishop.exception.CheckoutException;
import com.example.minishop.exception.EmptyCartException;
import com.example.minishop.model.Cart;
import com.example.minishop.model.CartItem;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class OrderService {

    private final OrderDAO orderDAO;

    public OrderService() {
        this(new OrderDAOImpl());
    }

    public OrderService(OrderDAO orderDAO) {
        this.orderDAO = orderDAO;
    }

    public Order checkout(Cart cart, String customerName, String customerEmail)
            throws EmptyCartException, CheckoutException {
        if (cart == null || cart.isEmpty()) {
            throw new EmptyCartException("Your cart is empty. Add a product before checkout.");
        }
        validateCustomer(customerName, customerEmail);

        try {
            Order order = new Order();
            order.setCustomerName(customerName.trim());
            order.setCustomerEmail(customerEmail.trim());
            order.setCreatedAt(LocalDateTime.now());
            order.setTotalAmount(cart.getTotalAmount());

            List<OrderItem> orderItems = new ArrayList<>();
            for (CartItem cartItem : cart.getItems()) {
                OrderItem orderItem = new OrderItem();
                orderItem.setProduct(cartItem.getProduct());
                orderItem.setQuantity(cartItem.getQuantity());
                orderItem.setUnitPrice(cartItem.getProduct().getPrice());
                orderItem.setSubtotal(cartItem.getSubtotal());
                orderItems.add(orderItem);
            }

            order.setItems(orderItems);
            Order savedOrder = orderDAO.save(order);
            return savedOrder;
        } catch (RuntimeException ex) {
            throw new CheckoutException("Checkout could not be completed.", ex);
        }
    }

    public List<Order> getAllOrders() {
        return orderDAO.findAll();
    }

    private void validateCustomer(String customerName, String customerEmail) throws CheckoutException {
        if (customerName == null || customerName.isBlank()) {
            throw new CheckoutException("Customer name is required.");
        }
        if (customerEmail == null || customerEmail.isBlank() || !customerEmail.contains("@")) {
            throw new CheckoutException("A valid email address is required.");
        }
    }
}
