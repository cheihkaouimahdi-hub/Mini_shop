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
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Mini Shop</title>
        <style>
            :root {
                color-scheme: light;
                --bg: #f2efe7;
                --surface: #fffdf8;
                --card: #ffffff;
                --text: #1f2933;
                --muted: #52606d;
                --brand: #0f766e;
                --brand-dark: #134e4a;
                --line: #d9e2ec;
                --accent: #f59e0b;
            }

            * {
                box-sizing: border-box;
            }

            body {
                margin: 0;
                font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
                color: var(--text);
                background:
                    radial-gradient(circle at top left, rgba(245, 158, 11, 0.18), transparent 24rem),
                    linear-gradient(180deg, #fcfaf5 0%, var(--bg) 100%);
            }

            a {
                color: inherit;
            }

            .page {
                max-width: 1120px;
                margin: 0 auto;
                padding: 2rem 1.25rem 3rem;
            }

            .hero {
                display: flex;
                justify-content: space-between;
                gap: 1.5rem;
                align-items: flex-start;
                padding: 2rem;
                background: rgba(255, 253, 248, 0.88);
                border: 1px solid rgba(15, 118, 110, 0.12);
                border-radius: 28px;
                box-shadow: 0 24px 60px rgba(31, 41, 51, 0.08);
                backdrop-filter: blur(8px);
            }

            .hero h1 {
                margin: 0 0 0.5rem;
                font-size: clamp(2.1rem, 4vw, 3.6rem);
                line-height: 1.02;
                letter-spacing: -0.04em;
            }

            .hero p {
                margin: 0;
                max-width: 42rem;
                color: var(--muted);
                font-size: 1.05rem;
            }

            .cart-link {
                display: inline-flex;
                align-items: center;
                gap: 0.5rem;
                padding: 0.85rem 1.15rem;
                border-radius: 999px;
                background: var(--brand-dark);
                color: #ffffff;
                text-decoration: none;
                font-weight: 600;
                white-space: nowrap;
            }

            .cart-link span {
                display: inline-flex;
                align-items: center;
                justify-content: center;
                min-width: 1.75rem;
                height: 1.75rem;
                padding: 0 0.45rem;
                border-radius: 999px;
                background: rgba(255, 255, 255, 0.18);
            }

            .grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
                gap: 1.25rem;
                margin-top: 2rem;
            }

            .product-card {
                display: grid;
                gap: 1rem;
                padding: 1.25rem;
                background: var(--card);
                border: 1px solid rgba(15, 118, 110, 0.1);
                border-radius: 22px;
                box-shadow: 0 18px 45px rgba(31, 41, 51, 0.06);
            }

            .product-card small {
                color: var(--brand);
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 0.08em;
            }

            .product-card h2 {
                margin: 0;
                font-size: 1.35rem;
            }

            .product-card p {
                margin: 0;
                color: var(--muted);
                min-height: 3.5rem;
            }

            .product-footer {
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 0.75rem;
            }

            .price {
                font-size: 1.4rem;
                font-weight: 700;
            }

            .product-card form {
                display: flex;
                gap: 0.75rem;
                align-items: center;
            }

            input[type="number"] {
                width: 4.5rem;
                padding: 0.7rem;
                border: 1px solid var(--line);
                border-radius: 12px;
                background: #fff;
            }

            button {
                border: none;
                border-radius: 12px;
                background: var(--brand);
                color: #fff;
                padding: 0.75rem 1rem;
                font-weight: 700;
                cursor: pointer;
            }

            button:hover {
                background: #115e59;
            }

            @media (max-width: 720px) {
                .hero {
                    flex-direction: column;
                }

                .product-footer,
                .product-card form {
                    align-items: stretch;
                    flex-direction: column;
                }

                input[type="number"],
                button {
                    width: 100%;
                }
            }
        </style>
    </head>
    <body>
        <main class="page">
            <section class="hero">
                <div>
                    <h1>Mini Shop</h1>
                    <p>
                        A compact Jakarta EE storefront with servlet controllers, a session cart,
                        and a simple checkout flow built on the structure you requested.
                    </p>
                </div>
                <a class="cart-link" href="<%= contextPath %>/cart">
                    View Cart
                    <span><%= itemCount %></span>
                </a>
            </section>

            <p style="margin: 1rem 0 0;">
                <a href="<%= contextPath %>/orders" style="font-weight: 700; text-decoration: none; color: var(--brand-dark);">
                    View Saved Orders
                </a>
            </p>

            <section class="grid">
                <% for (Product product : products) { %>
                <article class="product-card">
                    <div>
                        <small><%= product.getCategory() %></small>
                        <h2><%= product.getName() %></h2>
                    </div>
                    <p><%= product.getDescription() %></p>
                    <div class="product-footer">
                        <span class="price">$<%= product.getPrice() %></span>
                        <form action="<%= contextPath %>/cart" method="post">
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="productId" value="<%= product.getId() %>">
                            <input type="number" name="quantity" min="1" value="1">
                            <button type="submit">Add to Cart</button>
                        </form>
                    </div>
                </article>
                <% } %>
            </section>
        </main>
    </body>
</html>
