<%@ page import="java.util.List" %>
<%@ page import="model.AdminOrderView" %>
<%@ page import="model.User" %>
<%
    String ctx = request.getContextPath();
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !currentUser.isAdmin()) {
        response.sendRedirect("login.jsp?error=Admin login required.");
        return;
    }
    List<AdminOrderView> orders = (List<AdminOrderView>) request.getAttribute("orders");
    String error = (String) request.getAttribute("error");
    if (error == null) {
        error = request.getParameter("error");
    }
    String message = request.getParameter("message");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Orders</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <div class="panel" data-aos="fade-up">
        <h2 style="margin-top: 0;">Order Dashboard</h2>
        <div class="nav-links">
            <a href="<%= ctx %>/admin"><i class="fa-solid fa-shield"></i> Admin Panel</a>
            <a href="<%= ctx %>/menu"><i class="fa-solid fa-utensils"></i> Menu</a>
            <a href="<%= ctx %>/logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
        </div>

        <% if (error != null && !error.isBlank()) { %>
            <p class="alert alert-error"><%= error %></p>
        <% } %>
        <% if (message != null && !message.isBlank()) { %>
            <p class="alert alert-success"><%= message %></p>
        <% } %>

        <table>
            <tr>
                <th>Order ID</th>
                <th>Customer</th>
                <th>Email</th>
                <th>Total</th>
                <th>Address</th>
                <th>Created</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
            <% if (orders != null) {
                for (AdminOrderView o : orders) { %>
            <tr>
                <td>#<%= o.getOrderId() %></td>
                <td><%= o.getCustomerName() %></td>
                <td><%= o.getCustomerEmail() %></td>
                <td>Rs. <%= o.getTotal() %></td>
                <td><%= o.getAddress() %></td>
                <td><%= o.getCreatedAt() %></td>
                <td>
                    <% if ("DELIVERED".equalsIgnoreCase(o.getStatus())) { %>
                        <span class="status-pill status-delivered">DELIVERED</span>
                    <% } else if ("CANCELLED".equalsIgnoreCase(o.getStatus())) { %>
                        <span class="status-pill status-cancelled">CANCELLED</span>
                    <% } else { %>
                        <span class="status-pill status-pending">PENDING</span>
                    <% } %>
                </td>
                <td>
                    <div class="row">
                        <form action="<%= ctx %>/admin/orders" method="post">
                            <input type="hidden" name="orderId" value="<%= o.getOrderId() %>">
                            <input type="hidden" name="status" value="DELIVERED">
                            <button class="btn btn-primary btn-sm" type="submit">Delivered</button>
                        </form>
                        <form action="<%= ctx %>/admin/orders" method="post">
                            <input type="hidden" name="orderId" value="<%= o.getOrderId() %>">
                            <input type="hidden" name="status" value="CANCELLED">
                            <button class="btn btn-danger btn-sm" type="submit">Cancelled</button>
                        </form>
                    </div>
                </td>
            </tr>
            <% }
            } %>
        </table>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script src="https://cdn.jsdelivr.net/npm/gsap@3.12.5/dist/gsap.min.js"></script>
<script src="<%= ctx %>/assets/app.js"></script>
</body>
</html>
