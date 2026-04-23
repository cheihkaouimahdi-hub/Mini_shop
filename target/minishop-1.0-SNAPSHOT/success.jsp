<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="com.example.minishop.entity.Order" %>
<%@ page import="com.example.minishop.entity.OrderItem" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    String contextPath = request.getContextPath();
    Order order = (Order) session.getAttribute("lastOrder");
    String formattedDate = "";
    if (order != null && order.getCreatedAt() != null) {
        formattedDate = order.getCreatedAt().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
        session.removeAttribute("lastOrder");
    }
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Order Success</title>
        <style>
            body {
                margin: 0;
                font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
                background: linear-gradient(180deg, rgba(15, 118, 110, 0.14), #f8fafc);
                color: #1f2933;
            }

            .page {
                max-width: 760px;
                margin: 0 auto;
                padding: 3rem 1.25rem;
            }

            .card {
                background: #ffffff;
                border-radius: 28px;
                padding: 2rem;
                box-shadow: 0 25px 60px rgba(31, 41, 51, 0.1);
            }

            h1 {
                margin-top: 0;
                color: #0f766e;
            }

            ul {
                padding-left: 1.25rem;
            }

            a {
                color: #134e4a;
                font-weight: 700;
            }
        </style>
    </head>
    <body>
        <main class="page">
            <section class="card">
                <% if (order == null) { %>
                <h1>No recent order</h1>
                <p>The success page is available after a completed checkout.</p>
                <% } else { %>
                <h1>Order confirmed</h1>
                <p>Order #<strong><%= order.getId() %></strong> was created on <strong><%= formattedDate %></strong>.</p>
                <p>
                    Customer: <strong><%= order.getCustomerName() %></strong><br>
                    Email: <strong><%= order.getCustomerEmail() %></strong><br>
                    Total: <strong>$<%= order.getTotalAmount() %></strong>
                </p>
                <h2>Items</h2>
                <ul>
                    <% for (OrderItem item : order.getItems()) { %>
                    <li>
                        <%= item.getProduct().getName() %> x <%= item.getQuantity() %>
                        ($<%= item.getSubtotal() %>)
                    </li>
                    <% } %>
                </ul>
                <% } %>
                <p>
                    <a href="<%= contextPath %>/products">Back to catalog</a>
                    &nbsp;|&nbsp;
                    <a href="<%= contextPath %>/orders">View saved orders</a>
                </p>
            </section>
        </main>
    </body>
</html>
