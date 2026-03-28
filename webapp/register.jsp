<%
    String ctx = request.getContextPath();
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Register</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <div class="panel" style="max-width: 560px; margin: 30px auto;" data-aos="zoom-in-up">
        <h2>Create Account</h2>
        <p class="subtitle">Join and start placing orders in seconds.</p>
        <% if (error != null && !error.isBlank()) { %>
            <p class="alert alert-error"><%= error %></p>
        <% } %>
        <form action="<%= ctx %>/register" method="post">
            <label><i class="fa-regular fa-user"></i> Full Name</label>
            <input type="text" name="name" required>
            <label><i class="fa-regular fa-envelope"></i> Email</label>
            <input type="email" name="email" required>
            <label><i class="fa-solid fa-lock"></i> Password</label>
            <input type="password" name="password" required>
            <button class="btn btn-primary mt-2" type="submit"><i class="fa-solid fa-user-plus"></i> Create Account</button>
        </form>
        <p>Already registered? <a href="<%= ctx %>/login.jsp">Login</a></p>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script src="https://cdn.jsdelivr.net/npm/gsap@3.12.5/dist/gsap.min.js"></script>
<script src="<%= ctx %>/assets/app.js"></script>
</body>
</html>
