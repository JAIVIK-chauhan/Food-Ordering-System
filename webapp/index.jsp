<%
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Food Ordering System</title>
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <div class="panel" style="max-width: 720px; margin: 40px auto;">
        <h1 class="hero-title">Food Ordering System</h1>
        <p class="subtitle">Fresh meals, fast checkout, and a clean ordering flow.</p>
        <div class="row">
            <a class="btn btn-primary" href="<%= ctx %>/login.jsp">Login</a>
            <a class="btn btn-accent" href="<%= ctx %>/register.jsp">Register</a>
        </div>
    </div>
</div>
</body>
</html>
