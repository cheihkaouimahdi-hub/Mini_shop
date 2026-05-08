<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%
    String contextPath = request.getContextPath();
    String errorMessage = (String) request.getAttribute("errorMessage");
    if (errorMessage == null || errorMessage.isBlank()) {
        errorMessage = "The request could not be completed.";
    }
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Error - TECHNO</title>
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

        <!-- Error Container -->
        <div class="cart-container" style="text-align: center; padding: 4rem 1.25rem;">
            <div style="background: white; border-radius: 1.5rem; padding: 3rem; max-width: 600px; margin: 0 auto; border: 1px solid #e5e7eb; box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);">
                <div style="font-size: 3rem; margin-bottom: 1rem;">⚠️</div>
                <h1 style="color: #ef4444; font-size: 2rem; margin: 0 0 1rem;">Oops! Something Went Wrong</h1>
                <p style="color: #52606d; font-size: 1.05rem; margin-bottom: 2rem; line-height: 1.6;">
                    <%= errorMessage %>
                </p>
                <div style="display: flex; gap: 1rem; justify-content: center; flex-wrap: wrap;">
                    <a href="<%= contextPath %>/products" class="btn btn-primary">Back to Shop</a>
                    <a href="<%= contextPath %>/cart" class="btn btn-secondary">View Cart</a>
                    <a href="<%= contextPath %>/" class="btn btn-secondary">Go Home</a>
                </div>
            </div>
        </div>

        <!-- Footer -->
        <footer style="background: #000; color: #fff; padding: 3rem 1.25rem; text-align: center; margin-top: 3rem;">
            <p>&copy; 2026 TECHNO Shop. All rights reserved.</p>
        </footer>
    </body>
</html>
