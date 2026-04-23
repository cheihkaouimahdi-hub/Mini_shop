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
    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Orders</title>
        <style>
            :root {
                --bg: #f4f1eb;
                --panel: #ffffff;
                --text: #1f2933;
                --muted: #52606d;
                --brand: #0f766e;
                --line: #d9e2ec;
            }

            * { box-sizing: border-box; }

            body {
                margin: 0;
                font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
                color: var(--text);
                background: linear-gradient(180deg, rgba(15, 118, 110, 0.08), transparent 16rem), var(--bg);
            }

            .page {
                max-width: 1100px;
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

            .header h1 { margin: 0; }

            .header a {
                color: var(--brand);
                text-decoration: none;
                font-weight: 700;
            }

            .order-list {
                display: grid;
                gap: 1rem;
            }

            .card {
                background: var(--panel);
                border: 1px solid var(--line);
                border-radius: 20px;
                padding: 1.25rem;
                box-shadow: 0 16px 40px rgba(31, 41, 51, 0.06);
            }

            .meta {
                display: flex;
                flex-wrap: wrap;
                gap: 1rem;
                color: var(--muted);
                margin-bottom: 0.75rem;
            }

            ul {
                margin: 0.75rem 0 0;
                padding-left: 1.25rem;
            }
        </style>
    </head>
    <body>
        <main class="page">
            <div class="header">
                <div>
                    <h1>Saved Orders</h1>
                    <p>These rows are loaded from the Mini Shop database tables.</p>
                </div>
                <a href="<%= contextPath %>/products">Back to catalog</a>
            </div>

            <% if (orders.isEmpty()) { %>
            <section class="card">
                <h2>No orders yet</h2>
                <p>Place an order from the cart to verify the database integration.</p>
            </section>
            <% } else { %>
            <section class="order-list">
                <% for (Order order : orders) { %>
                <article class="card">
                    <h2>Order #<%= order.getId() %></h2>
                    <div class="meta">
                        <span><strong>Customer:</strong> <%= order.getCustomerName() %></span>
                        <span><strong>Email:</strong> <%= order.getCustomerEmail() %></span>
                        <span><strong>Date:</strong> <%= order.getCreatedAt().format(formatter) %></span>
                        <span><strong>Total:</strong> $<%= order.getTotalAmount() %></span>
                    </div>
                    <ul>
                        <% for (OrderItem item : order.getItems()) { %>
                        <li><%= item.getProduct().getName() %> x <%= item.getQuantity() %> ($<%= item.getSubtotal() %>)</li>
                        <% } %>
                    </ul>
                </article>
                <% } %>
            </section>
            <% } %>
        </main>
    </body>
</html>
