<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order Successful</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">
</head>
<body style="background: linear-gradient(135deg, #a5d6a7 0%, #66bb6a 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center;">

<div class="card" style="text-align: center; max-width: 500px; padding: 50px; border-radius: 20px; box-shadow: 0 20px 50px rgba(0,0,0,0.15);">

    <div style="width: 100px; height: 100px; background: #e8f5e9; color: #43a047; border-radius: 50%; display: inline-flex; align-items: center; justify-content: center; font-size: 3rem; margin-bottom: 25px;">
        <i class="fas fa-check"></i>
    </div>

    <h1 style="color: var(--text-dark); margin-bottom: 10px;">Payment Successful!</h1>
    <p style="color: #777; font-size: 1.1rem;">Your order has been placed and is being prepared.</p>

    <br>
    <div style="background: #fafafa; padding: 15px; border-radius: 8px; margin-bottom: 30px;">
        <p style="margin: 0; color: #555;"><i class="fas fa-utensils"></i> Enjoy your meal!</p>
    </div>

    <a href="customer_home.jsp" class="btn btn-primary" style="padding: 12px 30px;">
        Return to Home
    </a>
</div>

</body>
</html>