<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="com.example.minishop.entity.Order" %>
<%@ page import="com.example.minishop.entity.OrderItem" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    String contextPath = request.getContextPath();
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    if (orders == null) {
        response.sendRedirect(contextPath + "/orders");
        return;
    }
    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MMM dd, yyyy HH:mm");
    
    // Images réelles pour les produits
    String[] productImages = {
        "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=300&h=300&fit=crop",
        "https://images.unsplash.com/photo-1484704849700-f032a568e944?w=300&h=300&fit=crop",
        "https://images.unsplash.com/photo-1487215078519-e21cc028cb29?w=300&h=300&fit=crop",
        "https://images.unsplash.com/photo-1542296332-2e4473517c6d?w=300&h=300&fit=crop",
        "https://images.unsplash.com/photo-1511707267537-b85faf00021e?w=300&h=300&fit=crop",
        "https://images.unsplash.com/photo-1528980411436-85e4e8f1d4f2?w=300&h=300&fit=crop"
    };
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Orders - TECHNO</title>
        <link rel="stylesheet" href="<%= contextPath %>/styles.css">
    </head>
    <body>
        <!-- Header -->
        <header>
            <div class="header-top">Free shipping for all order over $100</div>
            <nav>
                <a href="<%= contextPath %>/" class="logo">TECHNO</a>
                <ul class="nav-links">
                    <li><a href="<%= contextPath %>/">Home</a></li>
                    <li><a href="<%= contextPath %>/products">Shop Now</a></li>
                    <li><a href="<%= contextPath %>/orders">Orders</a></li>
                    <li><a href="#contact">Contact</a></li>
                </ul>
                <div class="nav-right">
                    <span class="search-icon">🔍</span>
                    <a href="<%= contextPath %>/cart" class="cart-badge">
                        <span class="cart-icon">🛒</span>
                    </a>
                </div>
            </nav>
        </header>

        <!-- Orders Container -->
        <div class="orders-container">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
                <div>
                    <h1 style="margin: 0; font-size: 2.5rem; font-weight: 900;">Your Orders</h1>
                    <p style="color: #52606d; margin: 0.5rem 0 0;">View your order history and tracking information</p>
                </div>
                <a href="<%= contextPath %>/products" class="btn btn-primary">Continue Shopping</a>
            </div>

            <% if (orders.isEmpty()) { %>
            <div class="order-card" style="text-align: center; padding: 3rem;">
                <h2 style="font-size: 1.5rem; margin: 0 0 1rem;">No Orders Yet</h2>
                <p style="color: #52606d; margin-bottom: 1.5rem;">You haven't placed any orders yet. Start shopping to create your first order!</p>
                <a href="<%= contextPath %>/products" class="btn btn-primary">Shop Now</a>
            </div>
            <% } else { %>
            <% for (Order order : orders) { %>
            <div class="order-card">
                <div class="order-header">
                    <div>
                        <div class="order-id">Order #<%= order.getId() %></div>
                        <div style="color: #52606d; font-size: 0.9rem; margin-top: 0.25rem;">
                            <%= order.getCreatedAt().format(formatter) %>
                        </div>
                    </div>
                    <div style="display: flex; gap: 1rem; align-items: center;">
                        <span class="order-status status-completed">Completed</span>
                        <div style="text-align: right;">
                            <div style="font-size: 0.9rem; color: #52606d;">Total:</div>
                            <div style="font-size: 1.3rem; font-weight: 800; color: #f59e0b;">$<%= order.getTotalAmount() %></div>
                        </div>
                    </div>
                </div>

                <div style="background: #f9f9f9; padding: 1rem; border-radius: 0.5rem; margin-bottom: 1rem;">
                    <div style="display: grid; grid-template-columns: 2fr 1fr 1fr; gap: 1rem; font-size: 0.9rem;">
                        <div>
                            <div style="color: #52606d; font-size: 0.85rem; text-transform: uppercase; margin-bottom: 0.25rem;">Customer</div>
                            <div style="font-weight: 600;"><%= order.getCustomerName() %></div>
                            <div style="color: #52606d; font-size: 0.9rem;"><%= order.getCustomerEmail() %></div>
                        </div>
                        <div>
                            <div style="color: #52606d; font-size: 0.85rem; text-transform: uppercase; margin-bottom: 0.25rem;">Items</div>
                            <div style="font-weight: 600;"><%= order.getItems().size() %> Product(s)</div>
                        </div>
                        <div>
                            <div style="color: #52606d; font-size: 0.85rem; text-transform: uppercase; margin-bottom: 0.25rem;">Date</div>
                            <div style="font-weight: 600;"><%= order.getCreatedAt().toLocalDate() %></div>
                        </div>
                    </div>
                </div>

                <div class="order-items">
                    <h3 style="margin: 0 0 1rem; font-size: 1.05rem;">Order Items</h3>
                    <% 
                        int itemIndex = 0;
                        for (OrderItem item : order.getItems()) { 
                    %>
                    <div class="order-item" style="display: flex; gap: 1rem; align-items: flex-start; padding: 1rem 0; border-bottom: 1px solid #e5e7eb;">
                        <img src="<%= productImages[itemIndex % productImages.length] %>" alt="<%= item.getProduct().getName() %>" style="width: 80px; height: 80px; object-fit: cover; border-radius: 0.375rem; flex-shrink: 0;">
                        <div style="flex: 1;">
                            <div style="font-weight: 600;"><%= item.getProduct().getName() %></div>
                            <div style="color: #52606d; font-size: 0.9rem; margin-top: 0.25rem;"><%= item.getProduct().getCategory() %></div>
                        </div>
                        <div style="text-align: right; flex-shrink: 0;">
                            <div style="color: #52606d; font-size: 0.9rem;">Qty: <strong><%= item.getQuantity() %></strong></div>
                            <div style="font-weight: 600; margin-top: 0.25rem;">$<%= item.getSubtotal() %></div>
                        </div>
                    </div>
                    <% 
                        itemIndex++;
                        } 
                    %>
                </div>

                <div class="order-total" style="margin-top: 1rem; padding-top: 1rem; border-top: 1px solid #e5e7eb;">
                    <span>Order Total:</span>
                    <span style="color: #f59e0b;">$<%= order.getTotalAmount() %></span>
                </div>
            </div>
            <% } %>
            <% } %>
        </div>

        <!-- Footer -->
        <footer style="background: #000; color: #fff; padding: 3rem 1.25rem; text-align: center; margin-top: 3rem;">
            <p>&copy; 2026 TECHNO Shop. All rights reserved.</p>
        </footer>
    </body>
</html>
