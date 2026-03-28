<%@ page import="java.util.List" %>
<%@ page import="model.OrderItem" %>
<%@ page import="model.User" %>
<%
    String ctx = request.getContextPath();
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("login.jsp?error=Please login first.");
        return;
    }
    List<OrderItem> cart = (List<OrderItem>) session.getAttribute("cart");
    String message = request.getParameter("message");
    String error = request.getParameter("error");
    String emailNote = request.getParameter("emailNote");
    String smsNote = request.getParameter("smsNote");
    String refNote = request.getParameter("refNote");
    double total = 0.0;
    if (cart != null) {
        for (OrderItem item : cart) {
            total += item.getLineTotal();
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Checkout</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <div class="panel" style="max-width: 700px; margin: 30px auto;" data-aos="fade-up">
        <h2 style="margin-top: 0;">Checkout</h2>
        <% if (message != null && !message.isBlank()) { %>
            <p class="alert alert-success"><%= message %></p>
            <% if (emailNote != null && !emailNote.isBlank()) { %>
                <p class="alert alert-success"><%= emailNote %></p>
            <% } %>
            <% if (smsNote != null && !smsNote.isBlank()) { %>
                <p class="alert alert-success"><%= smsNote %></p>
            <% } %>
            <% if (refNote != null && !refNote.isBlank()) { %>
                <p class="alert alert-success"><%= refNote %></p>
            <% } %>
            <p><a href="<%= ctx %>/menu"><i class="fa-solid fa-arrow-left"></i> Back to Menu</a></p>
        <% } else { %>
            <% if (error != null && !error.isBlank()) { %>
                <p class="alert alert-error"><%= error %></p>
            <% } %>
            <% if (cart == null || cart.isEmpty()) { %>
                <p>Your cart is empty. <a href="<%= ctx %>/menu">Go to menu</a></p>
            <% } else { %>
                <div class="total-box">Total payable: Rs. <%= total %></div>
                <form action="<%= ctx %>/order" method="post" style="margin-top: 12px;">
                    <label><i class="fa-solid fa-location-dot"></i> Delivery Address</label>
                    <input type="text" name="address" required>
                    <button class="btn btn-primary" type="submit"><i class="fa-solid fa-bag-shopping"></i> Place Order</button>
                </form>
            <% } %>
        <% } %>
        <p style="margin-top: 16px;"><a href="<%= ctx %>/cart"><i class="fa-solid fa-arrow-left"></i> Back to Cart</a></p>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script src="https://cdn.jsdelivr.net/npm/gsap@3.12.5/dist/gsap.min.js"></script>
<script src="<%= ctx %>/assets/app.js"></script>
</body>
</html>
