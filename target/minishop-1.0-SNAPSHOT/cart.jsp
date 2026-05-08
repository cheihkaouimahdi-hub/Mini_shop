<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="com.example.minishop.model.Cart" %>
<%@ page import="com.example.minishop.model.CartItem" %>
<%
    String contextPath = request.getContextPath();
    Cart cart = (Cart) request.getAttribute("cart");
    if (cart == null) {
        response.sendRedirect(contextPath + "/cart");
        return;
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
        <title>Your Cart - TECHNO</title>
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

        <!-- Cart Container -->
        <div class="cart-container">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
                <div>
                    <h1 style="margin: 0; font-size: 2.5rem; font-weight: 900;">Your Shopping Cart</h1>
                    <p style="color: #52606d; margin: 0.5rem 0 0;">Review items, adjust quantities, and complete your order</p>
                </div>
                <div style="display: flex; gap: 1rem;">
                    <a href="<%= contextPath %>/products" class="btn btn-secondary">Continue Shopping</a>
                    <a href="<%= contextPath %>/orders" class="btn btn-secondary">View Orders</a>
                </div>
            </div>

            <% if (cart.isEmpty()) { %>
            <div class="cart-items" style="text-align: center; padding: 3rem;">
                <h2 style="font-size: 1.5rem; margin: 0 0 1rem;">Cart is Empty</h2>
                <p style="color: #52606d; margin-bottom: 1.5rem;">Add some products from our catalog to get started</p>
                <a href="<%= contextPath %>/products" class="btn btn-primary">Browse Products</a>
            </div>
            <% } else { %>
            <div class="cart-layout">
                <div class="cart-items">
                    <h2 style="margin-top: 0; margin-bottom: 1.5rem; font-size: 1.3rem;">Items (<%= cart.getTotalItems() %>)</h2>
                    <table>
                        <thead>
                            <tr>
                                <th style="width: 10%;">Image</th>
                                <th style="width: 25%;">Product</th>
                                <th style="width: 12%;">Price</th>
                                <th style="width: 18%;">Quantity</th>
                                <th style="width: 15%;">Subtotal</th>
                                <th style="width: 20%;">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% 
                                int imageIndex = 0;
                                for (CartItem item : cart.getItems()) { 
                            %>
                            <tr>
                                <td>
                                    <img src="<%= productImages[imageIndex % productImages.length] %>" alt="<%= item.getProduct().getName() %>" style="width: 80px; height: 80px; object-fit: cover; border-radius: 0.375rem;">
                                </td>
                                <td>
                                    <strong style="display: block; margin-bottom: 0.25rem;"><%= item.getProduct().getName() %></strong>
                                    <span style="color: #52606d; font-size: 0.9rem;"><%= item.getProduct().getCategory() %></span>
                                </td>
                                <td>$<%= item.getProduct().getPrice() %></td>
                                <td>
                                    <form action="<%= contextPath %>/cart" method="post" style="display: flex; gap: 0.5rem; align-items: center;">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="productId" value="<%= item.getProduct().getId() %>">
                                        <input class="quantity-input" type="number" name="quantity" min="0" value="<%= item.getQuantity() %>">
                                        <button type="submit" style="background: #0f766e; color: white; border: none; padding: 0.5rem 1rem; border-radius: 0.375rem; cursor: pointer; font-weight: 600;">Update</button>
                                    </form>
                                </td>
                                <td><strong>$<%= item.getSubtotal() %></strong></td>
                                <td>
                                    <form action="<%= contextPath %>/cart" method="post">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="productId" value="<%= item.getProduct().getId() %>">
                                        <button type="submit" class="remove-btn">Remove</button>
                                    </form>
                                </td>
                            </tr>
                            <% 
                                imageIndex++;
                                } 
                            %>
                        </tbody>
                    </table>

                    <form action="<%= contextPath %>/cart" method="post" style="margin-top: 1.5rem;">
                        <input type="hidden" name="action" value="clear">
                        <button type="submit" class="remove-btn" style="width: 100%;">Clear Cart</button>
                    </form>
                </div>

                <div class="cart-summary">
                    <h2 style="margin-top: 0; margin-bottom: 1.5rem;">Order Summary</h2>
                    
                    <div class="summary-row">
                        <span>Subtotal</span>
                        <span>$<%= cart.getTotalAmount() %></span>
                    </div>
                    <div class="summary-row">
                        <span>Shipping</span>
                        <span>FREE</span>
                    </div>
                    <div class="summary-row">
                        <span>Tax (0%)</span>
                        <span>$0.00</span>
                    </div>
                    
                    <div class="summary-row total" style="padding-top: 1rem; border-top: 2px solid #e5e7eb;">
                        <span>Total:</span>
                        <span style="color: #f59e0b; font-size: 1.3rem;">$<%= cart.getTotalAmount() %></span>
                    </div>

                    <form action="<%= contextPath %>/checkout" method="post" style="margin-top: 2rem; display: flex; flex-direction: column; gap: 1rem;">
                        <h3 style="margin: 0; font-size: 1.1rem;">Checkout</h3>
                        <input type="text" name="customerName" placeholder="Full Name" required style="padding: 0.75rem; border: 1px solid #e5e7eb; border-radius: 0.5rem; font-size: 1rem;">
                        <input type="email" name="customerEmail" placeholder="Email Address" required style="padding: 0.75rem; border: 1px solid #e5e7eb; border-radius: 0.5rem; font-size: 1rem;">
                        <button type="submit" class="btn btn-primary" style="width: 100%;">Place Order</button>
                    </form>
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
