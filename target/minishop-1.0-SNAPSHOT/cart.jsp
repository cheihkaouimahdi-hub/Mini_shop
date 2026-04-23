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
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Your Cart</title>
        <style>
            :root {
                --bg: #f7f4ef;
                --panel: #ffffff;
                --text: #1f2933;
                --muted: #52606d;
                --brand: #0f766e;
                --brand-dark: #134e4a;
                --line: #d9e2ec;
                --danger: #b91c1c;
            }

            * {
                box-sizing: border-box;
            }

            body {
                margin: 0;
                font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
                color: var(--text);
                background:
                    linear-gradient(180deg, rgba(15, 118, 110, 0.08), transparent 18rem),
                    var(--bg);
            }

            .page {
                max-width: 1120px;
                margin: 0 auto;
                padding: 2rem 1.25rem 3rem;
            }

            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                gap: 1rem;
                margin-bottom: 1.5rem;
            }

            .header h1 {
                margin: 0;
                font-size: clamp(2rem, 4vw, 3rem);
            }

            .header a {
                color: var(--brand-dark);
                text-decoration: none;
                font-weight: 700;
            }

            .layout {
                display: grid;
                grid-template-columns: 2fr 1fr;
                gap: 1.5rem;
            }

            .panel {
                background: var(--panel);
                border: 1px solid rgba(15, 118, 110, 0.12);
                border-radius: 24px;
                padding: 1.4rem;
                box-shadow: 0 20px 50px rgba(31, 41, 51, 0.07);
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            th,
            td {
                padding: 0.95rem 0;
                border-bottom: 1px solid var(--line);
                text-align: left;
                vertical-align: top;
            }

            th {
                font-size: 0.85rem;
                color: var(--muted);
                text-transform: uppercase;
                letter-spacing: 0.08em;
            }

            form.inline {
                display: flex;
                gap: 0.5rem;
                align-items: center;
                flex-wrap: wrap;
            }

            input[type="number"],
            input[type="text"],
            input[type="email"] {
                width: 100%;
                padding: 0.75rem 0.9rem;
                border: 1px solid var(--line);
                border-radius: 12px;
                background: #fff;
            }

            .qty-field {
                width: 5rem;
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

            button.secondary {
                background: #e2e8f0;
                color: var(--text);
            }

            button.danger {
                background: var(--danger);
            }

            .summary {
                display: grid;
                gap: 1rem;
            }

            .summary-row {
                display: flex;
                justify-content: space-between;
                gap: 1rem;
                font-size: 1.05rem;
            }

            .summary-row strong {
                font-size: 1.25rem;
            }

            .checkout-form {
                display: grid;
                gap: 0.9rem;
                margin-top: 1rem;
            }

            .empty {
                display: grid;
                gap: 1rem;
                justify-items: start;
            }

            @media (max-width: 900px) {
                .layout {
                    grid-template-columns: 1fr;
                }
            }

            @media (max-width: 720px) {
                .header {
                    flex-direction: column;
                    align-items: flex-start;
                }

                table,
                thead,
                tbody,
                th,
                td,
                tr {
                    display: block;
                }

                thead {
                    display: none;
                }

                td {
                    padding: 0.75rem 0;
                }
            }
        </style>
    </head>
    <body>
        <main class="page">
            <div class="header">
                <div>
                    <h1>Your Cart</h1>
                    <p>Review items, adjust quantities, and complete the order.</p>
                </div>
                <div style="display: flex; gap: 1rem; flex-wrap: wrap;">
                    <a href="<%= contextPath %>/products">Continue shopping</a>
                    <a href="<%= contextPath %>/orders">View saved orders</a>
                </div>
            </div>

            <% if (cart.isEmpty()) { %>
            <section class="panel empty">
                <h2>Cart is empty</h2>
                <p>Add products from the catalog before checking out.</p>
                <a href="<%= contextPath %>/products">Browse products</a>
            </section>
            <% } else { %>
            <section class="layout">
                <div class="panel">
                    <table>
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Price</th>
                                <th>Quantity</th>
                                <th>Subtotal</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (CartItem item : cart.getItems()) { %>
                            <tr>
                                <td>
                                    <strong><%= item.getProduct().getName() %></strong><br>
                                    <span><%= item.getProduct().getCategory() %></span>
                                </td>
                                <td>$<%= item.getProduct().getPrice() %></td>
                                <td>
                                    <form class="inline" action="<%= contextPath %>/cart" method="post">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="productId" value="<%= item.getProduct().getId() %>">
                                        <input class="qty-field" type="number" name="quantity" min="0" value="<%= item.getQuantity() %>">
                                        <button class="secondary" type="submit">Update</button>
                                    </form>
                                </td>
                                <td>$<%= item.getSubtotal() %></td>
                                <td>
                                    <form class="inline" action="<%= contextPath %>/cart" method="post">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="productId" value="<%= item.getProduct().getId() %>">
                                        <button class="danger" type="submit">Remove</button>
                                    </form>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>

                    <form style="margin-top: 1rem;" action="<%= contextPath %>/cart" method="post">
                        <input type="hidden" name="action" value="clear">
                        <button class="danger" type="submit">Clear cart</button>
                    </form>
                </div>

                <aside class="panel summary">
                    <div class="summary-row">
                        <span>Items</span>
                        <span><%= cart.getTotalItems() %></span>
                    </div>
                    <div class="summary-row">
                        <span>Total</span>
                        <strong>$<%= cart.getTotalAmount() %></strong>
                    </div>

                    <form class="checkout-form" action="<%= contextPath %>/checkout" method="post">
                        <h2>Checkout</h2>
                        <input type="text" name="customerName" placeholder="Customer name" required>
                        <input type="email" name="customerEmail" placeholder="Email address" required>
                        <button type="submit">Place order</button>
                    </form>
                </aside>
            </section>
            <% } %>
        </main>
    </body>
</html>
