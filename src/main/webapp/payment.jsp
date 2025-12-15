<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Payment</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">
</head>
<body style="background-color: #f4f6f8;">

<div class="container centered-box">
    <div class="card" style="text-align: center; max-width: 500px; padding: 40px;">
        <h2 style="color: var(--primary); margin-bottom: 10px;">Scan to Pay</h2>
        <p style="color: #777;">Please scan the QR code using your e-wallet.</p>

        <div style="background: white; padding: 20px; border: 2px dashed #ccc; border-radius: 10px; display: inline-block; margin: 30px 0;">
            <img src="https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=IceKacangShopPayment"
                 alt="QR Code"
                 style="display: block;">
            <p style="margin-top: 10px; font-weight: bold; color: #333;">ICE KACANG SHOP</p>
        </div>

        <br>

        <form action="ProcessPaymentServlet" method="post">
            <button type="submit" class="btn btn-primary" style="width: 100%; padding: 15px; font-size: 1.1rem;">
                <i class="fas fa-check-circle"></i> I have made the payment
            </button>
        </form>

        <div style="margin-top: 20px;">
            <a href="checkout.jsp" style="color: #999; text-decoration: none;">Cancel Payment</a>
        </div>
    </div>
</div>
</body>
</html>