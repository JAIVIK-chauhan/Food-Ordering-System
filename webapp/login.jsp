<%
    String ctx = request.getContextPath();
    String error = request.getParameter("error");
    String message = request.getParameter("message");
    if (error == null) {
        error = (String) request.getAttribute("error");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <div class="panel" style="max-width: 560px; margin: 30px auto;">
        <h2>Login</h2>
        <p class="subtitle">Sign in to continue ordering.</p>
        <% if (error != null && !error.isBlank()) { %>
            <p class="alert alert-error"><%= error %></p>
        <% } %>
        <% if (message != null && !message.isBlank()) { %>
            <p class="alert alert-success"><%= message %></p>
        <% } %>
        <form action="<%= ctx %>/login" method="post">
            <label>Email</label>
            <input type="email" name="email" required>
            <label>Password</label>
            <input type="password" name="password" required>
            <button class="btn btn-primary" type="submit">Login</button>
        </form>
        <p>Don't have an account? <a href="<%= ctx %>/register.jsp">Register</a></p>
        <p>Admin login: <code>admin@food.com / admin123</code></p>
    </div>
</div>
</body>
</html>
