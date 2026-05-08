<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="com.example.minishop.entity.Order" %>
<%@ page import="com.example.minishop.entity.OrderItem" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    String contextPath = request.getContextPath();
    Order order = (Order) session.getAttribute("lastOrder");
    String formattedDate = "";
    if (order != null && order.getCreatedAt() != null) {
        formattedDate = order.getCreatedAt().format(DateTimeFormatter.ofPattern("MMM dd, yyyy HH:mm"));
        session.removeAttribute("lastOrder");
    }
    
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
        <title>Order Success - TECHNO</title>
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

        <!-- Success Container -->
        <div class="cart-container" style="padding: 4rem 1.25rem;">
            <% if (order == null) { %>
            <div style="background: white; border-radius: 1.5rem; padding: 3rem; max-width: 600px; margin: 0 auto; text-align: center; border: 1px solid #e5e7eb; box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);">
                <div style="font-size: 3rem; margin-bottom: 1rem;">❌</div>
                <h1 style="color: #1f2933; font-size: 2rem; margin: 0 0 1rem;">No Recent Order</h1>
                <p style="color: #52606d; margin-bottom: 2rem;">The success page is available after a completed checkout.</p>
                <a href="<%= contextPath %>/products" class="btn btn-primary">Start Shopping</a>
            </div>
            <% } else { %>
            <div style="background: white; border-radius: 1.5rem; padding: 3rem; max-width: 700px; margin: 0 auto; border: 2px solid #10b981; box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);">
                <div style="text-align: center; margin-bottom: 2rem;">
                    <div style="font-size: 3rem; margin-bottom: 1rem;">✅</div>
                    <h1 style="color: #10b981; font-size: 2rem; margin: 0;">Order Confirmed!</h1>
                    <p style="color: #52606d; margin: 0.5rem 0 0;">Thank you for your purchase</p>
                </div>

                <div style="background: #f9f9f9; padding: 1.5rem; border-radius: 1rem; margin-bottom: 2rem;">
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem;">
                        <div>
                            <div style="color: #52606d; font-size: 0.85rem; text-transform: uppercase; margin-bottom: 0.5rem;">Order Number</div>
                            <div style="font-size: 1.5rem; font-weight: 800; color: #1f2933;">#<%= order.getId() %></div>
                        </div>
                        <div>
                            <div style="color: #52606d; font-size: 0.85rem; text-transform: uppercase; margin-bottom: 0.5rem;">Order Date</div>
                            <div style="font-size: 1.1rem; font-weight: 600; color: #1f2933;"><%= formattedDate %></div>
                        </div>
                    </div>
                </div>

                <div style="background: #f9f9f9; padding: 1.5rem; border-radius: 1rem; margin-bottom: 2rem;">
                    <h3 style="margin: 0 0 1rem; font-size: 1.05rem;">Customer Information</h3>
                    <div style="display: grid; gap: 0.75rem;">
                        <div>
                            <span style="color: #52606d;">Name:</span>
                            <strong style="display: block; margin-top: 0.25rem;"><%= order.getCustomerName() %></strong>
                        </div>
                        <div>
                            <span style="color: #52606d;">Email:</span>
                            <strong style="display: block; margin-top: 0.25rem;"><%= order.getCustomerEmail() %></strong>
                        </div>
                    </div>
                </div>

                <div style="background: #f9f9f9; padding: 1.5rem; border-radius: 1rem; margin-bottom: 2rem;">
                    <h3 style="margin: 0 0 1rem; font-size: 1.05rem;">Order Items</h3>
                    <div style="display: grid; gap: 0.75rem;">
                        <% 
                            int itemIndex = 0;
                            for (OrderItem item : order.getItems()) { 
                        %>
                        <div style="display: flex; gap: 1rem; align-items: flex-start; padding: 0.75rem 0; border-bottom: 1px solid #e5e7eb;">
                            <img src="<%= productImages[itemIndex % productImages.length] %>" alt="<%= item.getProduct().getName() %>" style="width: 70px; height: 70px; object-fit: cover; border-radius: 0.375rem; flex-shrink: 0;">
                            <div style="flex: 1;">
                                <div style="font-weight: 600;"><%= item.getProduct().getName() %></div>
                                <div style="color: #52606d; font-size: 0.9rem; margin-top: 0.25rem;"><%= item.getProduct().getCategory() %></div>
                            </div>
                            <div style="text-align: right; flex-shrink: 0;">
                                <div style="color: #52606d;">Qty: <strong><%= item.getQuantity() %></strong></div>
                                <div style="font-weight: 600; color: #f59e0b; margin-top: 0.25rem;">$<%= item.getSubtotal() %></div>
                            </div>
                        </div>
                        <% 
                            itemIndex++;
                            } 
                        %>
                    </div>
                    <div style="display: flex; justify-content: space-between; align-items: center; padding: 1rem 0; border-top: 2px solid #e5e7eb; margin-top: 0.75rem;">
                        <strong>Total:</strong>
                        <span style="font-size: 1.3rem; font-weight: 800; color: #f59e0b;">$<%= order.getTotalAmount() %></span>
                    </div>
                </div>

                <div style="display: flex; gap: 1rem; justify-content: center; flex-wrap: wrap;">
                    <a href="<%= contextPath %>/products" class="btn btn-primary">Continue Shopping</a>
                    <a href="<%= contextPath %>/orders" class="btn btn-secondary">View All Orders</a>
                </div>
            </div>
            <% } %>
        </div>

        <!-- Footer -->
        <footer style="background: #000; color: #fff; padding: 3rem 1.25rem; text-align: center; margin-top: 3rem;">
            <p>&copy; 2026 TECHNO Shop. All rights reserved.</p>
        </footer>
    </body>
</html>
