<%@ page import="java.util.List" %>
<%@ page import="model.FoodItem" %>
<%@ page import="model.User" %>
<%
    String ctx = request.getContextPath();
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !currentUser.isAdmin()) {
        response.sendRedirect("login.jsp?error=Admin login required.");
        return;
    }
    List<FoodItem> items = (List<FoodItem>) request.getAttribute("items");
    String error = (String) request.getAttribute("error");
    if (error == null) {
        error = request.getParameter("error");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Panel</title>
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <div class="panel">
        <h2 style="margin-top: 0;">Admin Panel</h2>
        <div class="nav-links">
            <a href="<%= ctx %>/menu">Go to Menu</a>
            <a href="<%= ctx %>/logout">Logout</a>
        </div>

        <% if (error != null && !error.isBlank()) { %>
            <p class="alert alert-error"><%= error %></p>
        <% } %>

        <div class="grid admin-layout">
            <div class="card">
                <h3 style="margin-top: 0;">Add Food Item</h3>
                <form action="<%= ctx %>/admin" method="post">
                    <input type="hidden" name="action" value="add">
                    <label>Name</label>
                    <input type="text" name="name" required>
                    <label>Price</label>
                    <input type="number" step="0.01" min="1" name="price" required>
                    <button class="btn btn-primary" type="submit">Add Item</button>
                </form>
            </div>
            <div class="card">
                <h3 style="margin-top: 0;">Existing Food Items</h3>
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Price</th>
                        <th>Action</th>
                    </tr>
                    <% if (items != null) {
                        for (FoodItem item : items) { %>
                        <tr>
                            <td><%= item.getId() %></td>
                            <td><%= item.getName() %></td>
                            <td>Rs. <%= item.getPrice() %></td>
                            <td>
                                <form action="<%= ctx %>/admin" method="post">
                                    <input type="hidden" name="action" value="remove">
                                    <input type="hidden" name="id" value="<%= item.getId() %>">
                                    <button class="btn btn-danger" type="submit">Remove</button>
                                </form>
                            </td>
                        </tr>
                    <% }
                    } %>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>
