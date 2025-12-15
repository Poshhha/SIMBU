<%@ page import="com.icekacang.model.Product" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Shopping Cart</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">
</head>
<body>
<nav class="navbar">
    <a href="customer_home.jsp" class="brand"><i class="fas fa-store"></i> Home</a>
</nav>

<div class="container" style="padding-top: 40px;">
    <h2><i class="fas fa-shopping-cart" style="color: var(--accent);"></i> Your Cart</h2>

    <%
        List<Product> cart = (List<Product>) session.getAttribute("cart");
        double total = 0;
        if (cart == null || cart.isEmpty()) {
    %>
    <div style="text-align: center; margin-top: 50px;">
        <p style="font-size: 1.2rem; color: #888;">Your cart is currently empty.</p>
        <br>
        <a href="MenuServlet" class="btn btn-primary">Start Ordering</a>
    </div>
    <% } else { %>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>Product Name</th>
                <th>Description</th>
                <th>Price</th>
            </tr>
            </thead>
            <tbody>
            <% for(Product p : cart) {
                total += p.getPrice();
            %>
            <tr>
                <td><strong><%= p.getName() %></strong></td>
                <td style="color: #777;"><%= p.getDescription() %></td>
                <td style="font-weight: bold;">RM <%= p.getPrice() %></td>
            </tr>
            <% } %>
            <tr style="background-color: #fff8e1;">
                <td colspan="2" style="text-align: right; font-weight: bold;">Total Amount:</td>
                <td style="font-size: 1.2rem; color: var(--accent); font-weight: bold;">
                    RM <%= String.format("%.2f", total) %>
                </td>
            </tr>
            </tbody>
        </table>
    </div>

    <div style="text-align: right; margin-top: 30px;">
        <a href="MenuServlet" class="btn btn-outline" style="margin-right: 10px;">Continue Shopping</a>
        <a href="checkout.jsp" class="btn btn-primary">Proceed to Checkout <i class="fas fa-arrow-right"></i></a>
    </div>
    <% } %>
</div>
</body>
</html>