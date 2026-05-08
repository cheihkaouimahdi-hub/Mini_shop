<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="com.example.minishop.entity.Product" %>
<%@ page import="java.util.List" %>
<%
    String contextPath = request.getContextPath();
    List<Product> products = (List<Product>) request.getAttribute("products");
    Integer cartItemCount = (Integer) request.getAttribute("cartItemCount");
    if (products == null) {
        response.sendRedirect(contextPath + "/products");
        return;
    }
    int itemCount = cartItemCount == null ? 0 : cartItemCount;
    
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
        <title>TECHNO - Modern Shop</title>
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
                        <% if (itemCount > 0) { %>
                            <span class="cart-count"><%= itemCount %></span>
                        <% } %>
                    </a>
                </div>
            </nav>
        </header>

        <!-- Hero Section -->
        <section class="hero">
            <div class="hero-content">
                <h1>EARPHONE BUNDLE</h1>
                <p>iPhone, Earphone, Macbook, Mac & Speaker Available</p>
                <a href="<%= contextPath %>/products" class="btn btn-primary">Shop Now</a>
            </div>
            <div class="hero-image">
                <img src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400&h=400&fit=crop" alt="Earphone Bundle" style="max-width: 100%; height: auto;">
            </div>
        </section>

        <!-- Best Seller Section -->
        <div class="products-section">
            <h2 class="section-title">BEST SELLER</h2>
            <div class="products-grid">
                <% 
                    int count = 0;
                    for (Product product : products) { 
                        if (count >= 4) break;
                        count++;
                %>
                <div class="product-card">
                    <div class="product-image">
                        <img src="<%= productImages[count % productImages.length] %>" alt="<%= product.getName() %>" style="width: 100%; height: 100%; object-fit: cover;">
                        <div class="sale-badge">Sale</div>
                    </div>
                    <div class="product-info">
                        <div class="product-category"><%= product.getCategory() %></div>
                        <h3 class="product-name"><%= product.getName() %></h3>
                        <div class="product-price">
                            <span class="price-original">$299.00</span>
                            <span class="price-current">$<%= product.getPrice() %></span>
                        </div>
                        <div class="product-actions">
                            <form action="<%= contextPath %>/cart" method="post" style="flex: 1; display: flex; gap: 0.5rem;">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="productId" value="<%= product.getId() %>">
                                <input type="number" name="quantity" min="1" value="1" style="width: 60px; padding: 0.5rem; border: 1px solid #e5e7eb; border-radius: 0.375rem;">
                                <button type="submit" class="btn-add-cart" style="flex: 1; padding: 0.75rem 1rem;">Add to Cart</button>
                            </form>
                        </div>
                    </div>
                </div>
                <% } %>
            </div>
        </div>

        <!-- Shop by Category Section -->
        <div class="categories-section">
            <h2 class="section-title">SHOP BY CATEGORY</h2>
            <div class="categories-grid">
                <div class="category-card">
                    <img src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400&h=300&fit=crop" alt="Headphone">
                    <div class="category-label">Headphone</div>
                </div>
                <div class="category-card">
                    <img src="https://images.unsplash.com/photo-1484704849700-f032a568e944?w=400&h=300&fit=crop" alt="Earbuds">
                    <div class="category-label">Earbuds</div>
                </div>
                <div class="category-card">
                    <img src="https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=400&h=300&fit=crop" alt="Macbook">
                    <div class="category-label">Macbook</div>
                </div>
            </div>
        </div>

        <!-- Featured Products Section -->
        <div class="products-section">
            <h2 class="section-title">FEATURED PRODUCT</h2>
            <div class="products-grid">
                <% 
                    count = 0;
                    for (Product product : products) { 
                        if (count >= 4) break;
                        count++;
                %>
                <div class="product-card">
                    <div class="product-image">
                        <img src="<%= productImages[(count + 2) % productImages.length] %>" alt="<%= product.getName() %>" style="width: 100%; height: 100%; object-fit: cover;">
                    </div>
                    <div class="product-info">
                        <div class="product-category"><%= product.getCategory() %></div>
                        <h3 class="product-name"><%= product.getName() %></h3>
                        <div class="product-price">
                            <span class="price-current">$<%= product.getPrice() %></span>
                        </div>
                        <div class="product-actions">
                            <form action="<%= contextPath %>/cart" method="post" style="flex: 1; display: flex; gap: 0.5rem;">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="productId" value="<%= product.getId() %>">
                                <input type="number" name="quantity" min="1" value="1" style="width: 60px; padding: 0.5rem; border: 1px solid #e5e7eb; border-radius: 0.375rem;">
                                <button type="submit" class="btn-add-cart" style="flex: 1; padding: 0.75rem 1rem;">Add to Cart</button>
                            </form>
                        </div>
                    </div>
                </div>
                <% } %>
            </div>
        </div>

        <!-- Footer -->
        <footer style="background: #000; color: #fff; padding: 3rem 1.25rem; text-align: center; margin-top: 3rem;">
            <p>&copy; 2026 TECHNO Shop. All rights reserved.</p>
        </footer>
    </body>
</html>
