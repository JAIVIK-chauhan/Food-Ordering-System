<%
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>FoodOrderingSystem | Fresh. Fast. Flavorful.</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= ctx %>/assets/style.css">
</head>
<body>
<div class="container">
    <section class="landing-hero panel" data-aos="fade-up">
        <div class="landing-topbar">
            <span class="chip"><i class="fa-solid fa-crown"></i> Signature Kitchen Experience</span>
            <div class="landing-links">
                <a href="<%= ctx %>/login.jsp">Login</a>
                <a href="<%= ctx %>/register.jsp">Register</a>
            </div>
        </div>

        <div class="hero-grid">
            <div>
                <h1 class="hero-title">Food That Feels<br>Handcrafted For You</h1>
                <p class="subtitle">Discover chef-curated meals, smooth ordering, and delightful delivery from your own FoodOrderingSystem.</p>
                <div class="row mt-3">
                    <a class="btn btn-primary" href="<%= ctx %>/login.jsp"><i class="fa-solid fa-bowl-food"></i> Order Now</a>
                    <a class="btn btn-accent" href="<%= ctx %>/admin"><i class="fa-solid fa-shield"></i> Admin Login</a>
                </div>
            </div>
            <div class="hero-image-wrap">
                <img class="hero-image" src="https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1200&q=80" alt="Featured gourmet dish">
                <div class="chef-pick">
                    <h4>Chef Pick</h4>
                    <p>Woodfire Tandoori Pizza with herbed dip</p>
                </div>
            </div>
        </div>
    </section>

    <section class="panel section-block" data-aos="fade-up">
        <h2>How It Works</h2>
        <div class="grid how-grid">
            <div class="card">
                <h3><i class="fa-solid fa-user-check"></i> Sign In</h3>
                <p class="subtitle">Create account or login in seconds.</p>
            </div>
            <div class="card">
                <h3><i class="fa-solid fa-utensils"></i> Pick Your Meal</h3>
                <p class="subtitle">Browse menu, search quickly, and add items to cart.</p>
            </div>
            <div class="card">
                <h3><i class="fa-solid fa-truck-fast"></i> Place Order</h3>
                <p class="subtitle">Checkout with your address and track in admin dashboard.</p>
            </div>
        </div>
    </section>

    <section class="stats-strip panel" data-aos="zoom-in-up">
        <div class="stat-item">
            <span class="stat-number" data-count="1200">0</span>
            <span class="stat-label">Orders Served</span>
        </div>
        <div class="stat-item">
            <span class="stat-number" data-count="50">0</span>
            <span class="stat-label">Menu Options</span>
        </div>
        <div class="stat-item">
            <span class="stat-number" data-count="95">0</span>
            <span class="stat-label">Satisfaction %</span>
        </div>
    </section>

    <section class="panel section-block" data-aos="fade-up">
        <h2>Featured Plates</h2>
        <div class="menu-grid">
            <div class="card">
                <img class="food-image" src="https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=900&q=80" alt="Burger">
                <h3>Classic Burger</h3>
                <p class="subtitle">Juicy, stacked, and perfectly grilled.</p>
            </div>
            <div class="card">
                <img class="food-image" src="<%= ctx %>/assets/food/margherita-pizza.svg" alt="Margherita Pizza">
                <h3>Margherita Pizza</h3>
                <p class="subtitle">Cheesy comfort with fresh basil touch.</p>
            </div>
            <div class="card">
                <img class="food-image" src="https://images.unsplash.com/photo-1577805947697-89e18249d767?auto=format&fit=crop&w=900&q=80" alt="Shake">
                <h3>Chocolate Shake</h3>
                <p class="subtitle">Creamy blend finished with chocolate swirl.</p>
            </div>
        </div>
    </section>

    <section class="panel section-block testimonials" data-aos="fade-up">
        <h2>What People Say</h2>
        <div class="grid how-grid">
            <div class="card">
                <p>"Fast checkout, beautiful menu, and super clean experience."</p>
                <strong>- Aditi R.</strong>
            </div>
            <div class="card">
                <p>"Admin side is easy to manage and order statuses are smooth."</p>
                <strong>- Rahul K.</strong>
            </div>
            <div class="card">
                <p>"Feels like a real food product, not just a college demo."</p>
                <strong>- Priya M.</strong>
            </div>
        </div>
    </section>

    <footer class="landing-footer">
        <p>FoodOrderingSystem • Crafted with Servlets, JSP, JDBC, and love for food.</p>
    </footer>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script src="https://cdn.jsdelivr.net/npm/gsap@3.12.5/dist/gsap.min.js"></script>
<script src="<%= ctx %>/assets/app.js"></script>
</body>
</html>
