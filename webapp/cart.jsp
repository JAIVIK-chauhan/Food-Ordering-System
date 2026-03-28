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
    double total = 0.0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Cart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <div class="panel" data-aos="fade-up">
        <h2 style="margin-top: 0;">Your Cart</h2>
        <% if (cart == null || cart.isEmpty()) { %>
            <p>Your cart is empty.</p>
        <% } else { %>
            <table>
                <tr>
                    <th>Item</th>
                    <th>Price</th>
                    <th>Qty</th>
                    <th>Line Total</th>
                    <th>Action</th>
                </tr>
                <% for (OrderItem item : cart) {
                    total += item.getLineTotal();
                %>
            <tr>
                <td><%= item.getFoodName() %></td>
                <td>Rs. <%= item.getUnitPrice() %></td>
                <td><%= item.getQuantity() %></td>
                <td>Rs. <%= item.getLineTotal() %></td>
                <td>
                    <form action="<%= ctx %>/cart" method="post">
                        <input type="hidden" name="action" value="remove">
                        <input type="hidden" name="foodId" value="<%= item.getFoodId() %>">
                        <button class="btn btn-danger" type="submit"><i class="fa-solid fa-trash"></i> Remove</button>
                    </form>
                </td>
            </tr>
                <% } %>
            </table>
            <div class="total-box">Total: Rs. <%= total %></div>
        <% } %>
        <div class="nav-links" style="margin-top: 16px;">
            <a href="<%= ctx %>/menu"><i class="fa-solid fa-utensils"></i> Continue Shopping</a>
            <% if (cart != null && !cart.isEmpty()) { %>
                <a href="<%= ctx %>/checkout"><i class="fa-solid fa-credit-card"></i> Proceed to Checkout</a>
            <% } %>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script src="https://cdn.jsdelivr.net/npm/gsap@3.12.5/dist/gsap.min.js"></script>
<script src="<%= ctx %>/assets/app.js"></script>
</body>
</html>
