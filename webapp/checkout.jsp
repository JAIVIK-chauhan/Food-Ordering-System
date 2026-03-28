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
    <title>Checkout</title>
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <div class="panel" style="max-width: 700px; margin: 30px auto;">
        <h2 style="margin-top: 0;">Checkout</h2>
        <% if (message != null && !message.isBlank()) { %>
            <p class="alert alert-success"><%= message %></p>
            <p><a href="<%= ctx %>/menu">Back to Menu</a></p>
        <% } else { %>
            <% if (error != null && !error.isBlank()) { %>
                <p class="alert alert-error"><%= error %></p>
            <% } %>
            <% if (cart == null || cart.isEmpty()) { %>
                <p>Your cart is empty. <a href="<%= ctx %>/menu">Go to menu</a></p>
            <% } else { %>
                <div class="total-box">Total payable: Rs. <%= total %></div>
                <form action="<%= ctx %>/order" method="post" style="margin-top: 12px;">
                    <label>Delivery Address</label>
                    <input type="text" name="address" required>
                    <button class="btn btn-primary" type="submit">Place Order</button>
                </form>
            <% } %>
        <% } %>
        <p style="margin-top: 16px;"><a href="<%= ctx %>/cart">Back to Cart</a></p>
    </div>
</div>
</body>
</html>
