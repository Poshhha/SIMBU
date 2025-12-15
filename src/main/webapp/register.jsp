<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">
</head>
<body style="background: linear-gradient(135deg, #fff3e0 0%, #ffb74d 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center;">

<div class="card" style="width: 100%; max-width: 450px; padding: 40px; border-radius: 20px; box-shadow: 0 15px 35px rgba(0,0,0,0.1);">

    <div style="text-align: center; margin-bottom: 30px;">
        <div style="width: 70px; height: 70px; background: var(--accent); color: white; border-radius: 50%; display: inline-flex; align-items: center; justify-content: center; font-size: 1.8rem; margin-bottom: 15px; box-shadow: 0 5px 15px rgba(255, 111, 0, 0.3);">
            <i class="fas fa-user-plus"></i>
        </div>
        <h2 style="color: var(--text-dark);">Join the Family</h2>
        <p style="color: #999;">Create an account to order</p>
    </div>

    <form action="RegisterServlet" method="post">
        <div class="form-group">
            <label>Username</label>
            <input type="text" name="username" required>
        </div>
        <div class="form-group">
            <label>Email Address</label>
            <input type="email" name="email" required>
        </div>
        <div class="form-group">
            <label>Phone Number</label>
            <input type="text" name="phone" required>
        </div>
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <button type="submit" class="btn btn-secondary" style="width: 100%; margin-top: 10px; padding: 12px;">
            Create Account
        </button>
    </form>

    <div style="text-align: center; margin-top: 25px; font-size: 0.9rem;">
        Already have an account? <a href="login.jsp" style="color: var(--accent); font-weight: bold; text-decoration: none;">Login</a>
    </div>
</div>
</body>
</html>