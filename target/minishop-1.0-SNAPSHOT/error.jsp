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
        <title>Request Error</title>
        <style>
            body {
                margin: 0;
                font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
                background: linear-gradient(180deg, rgba(185, 28, 28, 0.12), #f8fafc);
                color: #1f2933;
            }

            .page {
                max-width: 720px;
                margin: 0 auto;
                padding: 3rem 1.25rem;
            }

            .card {
                background: #ffffff;
                border-radius: 28px;
                padding: 2rem;
                box-shadow: 0 25px 60px rgba(31, 41, 51, 0.1);
                border: 1px solid rgba(185, 28, 28, 0.15);
            }

            h1 {
                margin-top: 0;
                color: #b91c1c;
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
                <h1>Something went wrong</h1>
                <p><%= errorMessage %></p>
                <p><a href="<%= contextPath %>/products">Return to catalog</a></p>
                <p><a href="<%= contextPath %>/cart">Open cart</a></p>
            </section>
        </main>
    </body>
</html>
