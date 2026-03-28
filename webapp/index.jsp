<%
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Food Ordering System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <div class="panel" style="max-width: 760px; margin: 40px auto;" data-aos="fade-up">
        <span class="chip"><i class="fa-solid fa-utensils"></i> Classic Dining UI</span>
        <h1 class="hero-title">Food Ordering System</h1>
        <p class="subtitle">Fresh meals, fast checkout, and a clean ordering flow.</p>
        <div class="row mt-3">
            <a class="btn btn-primary" href="<%= ctx %>/login.jsp"><i class="fa-solid fa-right-to-bracket"></i> Login</a>
            <a class="btn btn-accent" href="<%= ctx %>/register.jsp"><i class="fa-solid fa-user-plus"></i> Register</a>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script src="https://cdn.jsdelivr.net/npm/gsap@3.12.5/dist/gsap.min.js"></script>
<script src="<%= ctx %>/assets/app.js"></script>
</body>
</html>
