<%@ page import="java.util.List" %>
<%@ page import="model.FoodItem" %>
<%@ page import="model.User" %>
<%
    String ctx = request.getContextPath();
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("login.jsp?error=Please login first.");
        return;
    }
    List<FoodItem> items = (List<FoodItem>) request.getAttribute("items");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Menu</title>
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <div class="panel">
        <div class="row space-between">
            <div>
                <h2 style="margin: 0;">Menu</h2>
                <p class="subtitle" style="margin-top: 6px;">Welcome, <strong><%= currentUser.getName() %></strong></p>
            </div>
            <div class="nav-links">
                <a href="<%= ctx %>/cart">View Cart</a>
                <% if (currentUser.isAdmin()) { %>
                    <a href="<%= ctx %>/admin">Admin Panel</a>
                <% } %>
                <a href="<%= ctx %>/logout">Logout</a>
            </div>
        </div>

        <% if (error != null) { %>
            <p class="alert alert-error"><%= error %></p>
        <% } %>

        <% if (items == null || items.isEmpty()) { %>
            <p>No food items available.</p>
        <% } else { %>
            <div class="menu-grid">
            <% for (FoodItem item : items) { %>
                <div class="card">
                    <h3><%= item.getName() %></h3>
                    <p class="subtitle">Price: Rs. <strong><%= item.getPrice() %></strong></p>
                    <form action="<%= ctx %>/cart" method="post">
                        <input type="hidden" name="foodId" value="<%= item.getId() %>">
                        <label>Qty</label>
                        <input class="input-sm" type="number" name="quantity" min="1" value="1">
                        <button class="btn btn-primary" type="submit">Add To Cart</button>
                    </form>
                </div>
            <% } %>
        </div>
        <% } %>
    </div>
</div>
</body>
</html>
