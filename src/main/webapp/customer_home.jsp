<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<% if(session.getAttribute("user") == null) { response.sendRedirect("login.jsp"); return; } %>
<!DOCTYPE html>
<html>
<head>
    <title>Home</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">
</head>
<body>
<nav class="navbar">
    <div class="brand"><i class="fas fa-ice-cream"></i> Ice Kacang</div>
    <div class="nav-links">
        <span>Welcome, ${user.username}</span>
        <a href="LogoutServlet"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </div>
</nav>

<div class="hero">
    <h1>Welcome Back!</h1>
    <p>Ready for a cold, sweet treat today?</p>
</div>

<div class="container">
    <div class="menu-grid">
        <div class="product-card" style="text-align: center; padding: 40px 20px;">
            <i class="fas fa-utensils" style="font-size: 3rem; color: var(--primary); margin-bottom: 20px;"></i>
            <h3>Order Now</h3>
            <p>Browse our menu and order fresh desserts.</p>
            <a href="MenuServlet" class="btn btn-primary">Go to Menu</a>
        </div>

        <div class="product-card" style="text-align: center; padding: 40px 20px;">
            <i class="fas fa-shopping-cart" style="font-size: 3rem; color: var(--accent); margin-bottom: 20px;"></i>
            <h3>View Cart</h3>
            <p>Check your selected items.</p>
            <a href="cart.jsp" class="btn btn-outline">View Cart</a>
        </div>

        <div class="product-card" style="text-align: center; padding: 40px 20px;">
            <i class="fas fa-history" style="font-size: 3rem; color: #607d8b; margin-bottom: 20px;"></i>
            <h3>History</h3>
            <p>Track your previous orders.</p>
            <a href="HistoryServlet" class="btn btn-outline">My Orders</a>
        </div>
    </div>
</div>
</body>
</html>
