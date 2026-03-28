<%@ page import="java.util.List" %>
<%@ page import="model.FoodItem" %>
<%@ page import="model.User" %>
<%!
    private String foodImageFor(String name, String ctx) {
        String n = name == null ? "" : name.toLowerCase();
        if (n.equals("margherita pizza")) return ctx + "/assets/food/margherita-pizza.svg";
        if (n.equals("tandoori pizza")) return ctx + "/assets/food/tandoori-pizza.svg";
        if (n.equals("paneer wrap")) return ctx + "/assets/food/paneer-wrap.svg";
        if (n.contains("burger")) return "https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=900&q=80";
        if (n.contains("pizza")) return "https://images.unsplash.com/photo-1548365328-8b849e67d127?auto=format&fit=crop&w=900&q=80";
        if (n.contains("fries")) return "https://images.unsplash.com/photo-1576107232684-1279f390859f?auto=format&fit=crop&w=900&q=80";
        if (n.contains("coffee")) return "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=900&q=80";
        if (n.contains("sandwich")) return "https://images.unsplash.com/photo-1528735602780-2552fd46c7af?auto=format&fit=crop&w=900&q=80";
        if (n.contains("pasta")) return "https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?auto=format&fit=crop&w=900&q=80";
        if (n.contains("wrap")) return "https://images.unsplash.com/photo-1647355189941-8e1700c688f0?auto=format&fit=crop&w=900&q=80";
        if (n.contains("momos")) return "https://images.unsplash.com/photo-1589302168068-964664d93dc0?auto=format&fit=crop&w=900&q=80";
        if (n.contains("shake")) return "https://images.unsplash.com/photo-1577805947697-89e18249d767?auto=format&fit=crop&w=900&q=80";
        if (n.contains("garlic")) return "https://images.unsplash.com/photo-1592415486689-125cbbfcbee2?auto=format&fit=crop&w=900&q=80";
        if (n.contains("salad")) return "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=80";
        if (n.contains("biryani")) return "https://images.unsplash.com/photo-1563379091339-03246963d29c?auto=format&fit=crop&w=900&q=80";
        if (n.contains("noodle")) return "https://images.unsplash.com/photo-1617093727343-374698b1b08d?auto=format&fit=crop&w=900&q=80";
        if (n.contains("dosa")) return "https://images.unsplash.com/photo-1668236543090-82eba5ee5976?auto=format&fit=crop&w=900&q=80";
        if (n.contains("idli")) return "https://images.unsplash.com/photo-1630383249896-424e482df921?auto=format&fit=crop&w=900&q=80";
        if (n.contains("taco")) return "https://images.unsplash.com/photo-1551504734-5ee1c4a1479b?auto=format&fit=crop&w=900&q=80";
        if (n.contains("sushi")) return "https://images.unsplash.com/photo-1579871494447-9811cf80d66c?auto=format&fit=crop&w=900&q=80";
        if (n.contains("brownie")) return "https://images.unsplash.com/photo-1606313564200-e75d5e30476f?auto=format&fit=crop&w=900&q=80";
        if (n.contains("ice cream")) return "https://images.unsplash.com/photo-1563805042-7684c019e1cb?auto=format&fit=crop&w=900&q=80";
        if (n.contains("mojito")) return "https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?auto=format&fit=crop&w=900&q=80";
        if (n.contains("nachos")) return "https://images.unsplash.com/photo-1513456852971-30c0b8199d4d?auto=format&fit=crop&w=900&q=80";
        if (n.contains("paneer tikka sandwich")) return "https://images.unsplash.com/photo-1619096252214-ef06c45683e3?auto=format&fit=crop&w=900&q=80";
        return "https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=900&q=80";
    }
%>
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
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Panel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <div class="panel" data-aos="fade-up">
        <h2 style="margin-top: 0;">Admin Panel</h2>
        <div class="nav-links">
            <a href="<%= ctx %>/menu"><i class="fa-solid fa-utensils"></i> Go to Menu</a>
            <a href="<%= ctx %>/admin/orders"><i class="fa-solid fa-receipt"></i> Manage Orders</a>
            <a href="<%= ctx %>/logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
        </div>

        <% if (error != null && !error.isBlank()) { %>
            <p class="alert alert-error"><%= error %></p>
        <% } %>

        <div class="grid admin-layout">
            <div class="card">
                <h3 style="margin-top: 0;">Add Food Item</h3>
                <form action="<%= ctx %>/admin" method="post">
                    <input type="hidden" name="action" value="add">
                    <label><i class="fa-regular fa-pen-to-square"></i> Name</label>
                    <input type="text" name="name" required>
                    <label><i class="fa-solid fa-indian-rupee-sign"></i> Price</label>
                    <input type="number" step="0.01" min="1" name="price" required>
                    <label><i class="fa-regular fa-image"></i> Image URL</label>
                    <input type="text" name="imageUrl" id="imageUrlInput" placeholder="https://...">
                    <small class="subtitle">Frontend-only helper; image is matched by item name.</small>
                    <label><i class="fa-solid fa-list"></i> Or Select Preset Image</label>
                    <select id="presetImageSelect" class="form-select">
                        <option value="">Select preset image</option>
                        <option value="https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=900&q=80">Burger</option>
                        <option value="https://images.unsplash.com/photo-1548365328-8b849e67d127?auto=format&fit=crop&w=900&q=80">Pizza</option>
                        <option value="https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?auto=format&fit=crop&w=900&q=80">Pasta</option>
                        <option value="https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=900&q=80">Salad</option>
                        <option value="https://images.unsplash.com/photo-1577805947697-89e18249d767?auto=format&fit=crop&w=900&q=80">Shake</option>
                    </select>
                    <button class="btn btn-primary mt-2" type="submit"><i class="fa-solid fa-plus"></i> Add Item</button>
                </form>
            </div>
            <div class="card">
                <h3 style="margin-top: 0;">Existing Food Items</h3>
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Image</th>
                        <th>Name</th>
                        <th>Price</th>
                        <th>Action</th>
                    </tr>
                    <% if (items != null) {
                        for (FoodItem item : items) { %>
                        <tr>
                            <td><%= item.getId() %></td>
                            <td><img class="admin-thumb" src="<%= foodImageFor(item.getName(), ctx) %>" alt="<%= item.getName() %>"></td>
                            <td><%= item.getName() %></td>
                            <td>Rs. <%= item.getPrice() %></td>
                            <td>
                                <form action="<%= ctx %>/admin" method="post">
                                    <input type="hidden" name="action" value="remove">
                                    <input type="hidden" name="id" value="<%= item.getId() %>">
                                    <button class="btn btn-danger" type="submit"><i class="fa-solid fa-trash"></i> Remove</button>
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
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script src="https://cdn.jsdelivr.net/npm/gsap@3.12.5/dist/gsap.min.js"></script>
<script src="<%= ctx %>/assets/app.js"></script>
<script>
    const presetSelect = document.getElementById("presetImageSelect");
    const imageInput = document.getElementById("imageUrlInput");
    if (presetSelect && imageInput) {
        presetSelect.addEventListener("change", function () {
            if (this.value) {
                imageInput.value = this.value;
            }
        });
    }
</script>
</body>
</html>
