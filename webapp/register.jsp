<%
    String ctx = request.getContextPath();
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register</title>
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <div class="panel" style="max-width: 560px; margin: 30px auto;">
        <h2>Create Account</h2>
        <p class="subtitle">Join and start placing orders in seconds.</p>
        <% if (error != null && !error.isBlank()) { %>
            <p class="alert alert-error"><%= error %></p>
        <% } %>
        <form action="<%= ctx %>/register" method="post">
            <label>Full Name</label>
            <input type="text" name="name" required>
            <label>Email</label>
            <input type="email" name="email" required>
            <label>Password</label>
            <input type="password" name="password" required>
            <button class="btn btn-primary" type="submit">Create Account</button>
        </form>
        <p>Already registered? <a href="<%= ctx %>/login.jsp">Login</a></p>
    </div>
</div>
</body>
</html>
