<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Security Check
    if(session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">
</head>
<body>
<nav class="navbar">
    <div class="brand"><i class="fas fa-user-shield"></i> Admin Panel</div>
    <div class="nav-links">
        <a href="LogoutServlet"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </div>
</nav>

<div class="hero">
    <h1>Dashboard</h1>
    <p>Manage your inventory and track your sales performance.</p>
</div>

<div class="container">
    <div class="menu-grid">

        <div class="product-card" style="text-align: center; padding: 40px 20px;">
            <i class="fas fa-clipboard-list" style="font-size: 3rem; color: var(--primary); margin-bottom: 20px;"></i>
            <h3>Manage Menu</h3>
            <p>Add new items, edit prices, or remove products.</p>
            <br>
            <a href="AdminMenuServlet" class="btn btn-primary">
                <i class="fas fa-edit"></i> Edit Menu
            </a>
        </div>

        <div class="product-card" style="text-align: center; padding: 40px 20px;">
            <i class="fas fa-chart-line" style="font-size: 3rem; color: var(--accent); margin-bottom: 20px;"></i>
            <h3>Sales Report</h3>
            <p>View purchase history and calculate total income.</p>
            <br>
            <a href="AdminHistoryServlet" class="btn btn-secondary">
                <i class="fas fa-file-invoice-dollar"></i> View Income
            </a>
        </div>

        <div class="product-card" style="text-align: center; padding: 40px 20px;">
            <i class="fas fa-store" style="font-size: 3rem; color: #607d8b; margin-bottom: 20px;"></i>
            <h3>Live Shop</h3>
            <p>Preview how the shop looks to customers.</p>
            <br>
            <a href="MenuServlet" target="_blank" class="btn btn-outline">
                <i class="fas fa-external-link-alt"></i> Visit Shop
            </a>
        </div>

    </div>
</div>
</body>
</html>
