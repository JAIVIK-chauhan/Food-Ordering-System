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
    <title>Cart</title>
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <div class="panel">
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
                        <button class="btn btn-danger" type="submit">Remove</button>
                    </form>
                </td>
            </tr>
                <% } %>
            </table>
            <div class="total-box">Total: Rs. <%= total %></div>
        <% } %>
        <div class="nav-links" style="margin-top: 16px;">
            <a href="<%= ctx %>/menu">Continue Shopping</a>
            <% if (cart != null && !cart.isEmpty()) { %>
                <a href="<%= ctx %>/checkout">Proceed to Checkout</a>
            <% } %>
        </div>
    </div>
</div>
</body>
</html>
