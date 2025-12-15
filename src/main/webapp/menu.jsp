<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Our Menu</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">
</head>
<body>
<nav class="navbar">
    <a href="customer_home.jsp" class="brand"><i class="fas fa-arrow-left"></i> Back</a>
    <div class="nav-links">
        <a href="cart.jsp" class="btn btn-secondary" style="padding: 8px 15px; border-radius: 20px;">
            <i class="fas fa-shopping-cart"></i> Cart
        </a>
    </div>
</nav>

<div class="container" style="margin-top: 40px;">
    <% if(request.getParameter("msg") != null) { %>
    <div style="background: #d4edda; color: #155724; padding: 15px; border-radius: 8px; margin-bottom: 20px; text-align: center;">
        <i class="fas fa-check-circle"></i> Item added to cart!
    </div>
    <% } %>

    <h2 style="text-align: center; margin-bottom: 30px;">Our Specialties</h2>

    <div class="menu-grid">
        <c:forEach var="p" items="${products}">
            <div class="product-card">
                <div style="overflow: hidden;">
                    <img src="${p.imageUrl}" alt="${p.name}" class="product-img" onerror="this.src='https://via.placeholder.com/300'">
                </div>

                <div class="product-info">
                    <span class="price-tag">RM ${p.price}0</span>
                    <h3>${p.name}</h3>
                    <p>${p.description}</p>

                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="id" value="${p.id}">
                        <button type="submit" class="btn btn-primary" style="width: 100%;">
                            <i class="fas fa-plus"></i> Add to Cart
                        </button>
                    </form>
                </div>
            </div>
        </c:forEach>
    </div>
</div>
</body>
</html>