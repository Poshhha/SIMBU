<%@ page import="com.icekacang.model.Product" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">
</head>
<body>
<nav class="navbar">
    <a href="customer_home.jsp" class="brand"><i class="fas fa-store"></i> Ice Kacang Shop</a>
</nav>

<div class="container" style="padding-top: 40px;">
    <div class="centered-box" style="min-height: auto;"> <div class="card" style="width: 100%; max-width: 700px; padding: 0; overflow: hidden;">

        <div style="background: var(--primary); color: white; padding: 20px; text-align: center;">
            <h2><i class="fas fa-clipboard-check"></i> Order Summary</h2>
        </div>

        <div style="padding: 30px;">
            <div class="table-container" style="box-shadow: none; margin-top: 0;">
                <table>
                    <thead>
                    <tr>
                        <th>Item</th>
                        <th style="text-align: right;">Price</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        List<Product> cart = (List<Product>) session.getAttribute("cart");
                        double total = 0;
                        if(cart != null) {
                            for(Product p : cart) {
                                total += p.getPrice();
                    %>
                    <tr>
                        <td><%= p.getName() %></td>
                        <td style="text-align: right;">RM <%= String.format("%.2f", p.getPrice()) %></td>
                    </tr>
                    <%      }
                    } %>

                    <tr style="background-color: #f1f8e9; font-weight: bold;">
                        <td style="text-align: right; color: var(--text-dark);">GRAND TOTAL</td>
                        <td style="text-align: right; color: var(--primary); font-size: 1.2rem;">
                            RM <%= String.format("%.2f", total) %>
                        </td>
                    </tr>
                    </tbody>
                </table>
            </div>

            <div style="margin-top: 30px; text-align: right;">
                <p style="margin-bottom: 20px; color: #666; font-size: 0.9rem;">
                    By confirming, you agree to make payment via QR code on the next screen.
                </p>

                <a href="cart.jsp" class="btn btn-outline" style="margin-right: 10px;">Back to Cart</a>

                <form action="payment.jsp" method="post" style="display: inline;">
                    <button type="submit" class="btn btn-primary">
                        Confirm & Pay <i class="fas fa-chevron-right"></i>
                    </button>
                </form>
            </div>
        </div>
    </div>
    </div>
</div>
</body>
</html>