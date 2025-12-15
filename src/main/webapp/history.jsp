<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Ice Kacang Shop</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">
</head>
<body>
<nav class="navbar">
    <a href="customer_home.jsp" class="brand">Home</a>
    <div class="nav-links">
        <a href="cart.jsp">Cart</a>
        <a href="LogoutServlet" class="btn-logout">Logout</a>
    </div>
</nav>

<div class="container">
    <h2>My Purchase History</h2>

    <c:if test="${empty orders}">
        <p>You haven't made any purchases yet.</p>
        <br>
        <a href="MenuServlet" class="btn btn-primary">Order Now</a>
    </c:if>

    <c:if test="${not empty orders}">
        <table>
            <tr>
                <th>Order ID</th>
                <th>Date</th>
                <th>Total Amount</th>
                <th>Status</th>
            </tr>
            <c:forEach var="o" items="${orders}">
                <tr>
                    <td>#${o.id}</td>
                    <td>${o.date}</td>
                    <td>RM ${o.amount}</td>
                    <td style="color: green; font-weight: bold;">Paid</td>
                </tr>
            </c:forEach>
        </table>
    </c:if>
</div>
</body>
</html>