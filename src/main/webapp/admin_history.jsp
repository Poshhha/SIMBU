<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sales Report</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">
</head>
<body>
<nav class="navbar">
    <a href="admin_home.jsp" class="brand"><i class="fas fa-arrow-left"></i> Dashboard</a>
</nav>

<div class="container" style="padding-top: 30px;">

    <div class="hero" style="padding: 2rem; border-radius: 15px; margin-bottom: 30px; background: linear-gradient(135deg, #26a69a, #00897b);">
        <p style="font-size: 1rem; margin-bottom: 5px;">Total Revenue Generated</p>
        <h1 style="font-size: 3rem; margin: 0;">RM <c:out value="${totalIncome}"/></h1>
    </div>

    <h3><i class="fas fa-history"></i> Transaction Log</h3>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>Order ID</th>
                <th>Customer</th>
                <th>Date & Time</th>
                <th>Amount</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="o" items="${orders}">
                <tr>
                    <td><span style="background: #eee; padding: 2px 8px; border-radius: 4px;">#${o.id}</span></td>
                    <td><i class="fas fa-user-circle" style="color: #ccc;"></i> ${o.username}</td>
                    <td>${o.date}</td>
                    <td style="color: green; font-weight: bold;">+ RM ${o.amount}</td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
