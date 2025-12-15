<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">
</head>
<body style="background: linear-gradient(135deg, #e0f2f1 0%, #4db6ac 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center;">

<div class="card" style="width: 100%; max-width: 400px; padding: 40px; border-radius: 20px; box-shadow: 0 15px 35px rgba(0,0,0,0.1);">

    <div style="text-align: center; margin-bottom: 30px;">
        <i class="fas fa-ice-cream" style="font-size: 3rem; color: var(--primary);"></i>
        <h2 style="margin-top: 10px; color: var(--text-dark);">Welcome Back</h2>
        <p style="color: #999;">Login to your account</p>
    </div>

    <% if(request.getParameter("error") != null) { %>
    <div style="background: #ffebee; color: #c62828; padding: 12px; border-radius: 8px; margin-bottom: 20px; text-align: center; font-size: 0.9rem;">
        <i class="fas fa-exclamation-triangle"></i> Invalid Username or Password
    </div>
    <% } %>

    <% if(request.getParameter("msg") != null) { %>
    <div style="background: #e8f5e9; color: #2e7d32; padding: 12px; border-radius: 8px; margin-bottom: 20px; text-align: center; font-size: 0.9rem;">
        <i class="fas fa-check-circle"></i> Registration Successful!
    </div>
    <% } %>

    <form action="LoginServlet" method="post">
        <div class="form-group">
            <label style="font-size: 0.9rem; color: #666;"><i class="fas fa-user"></i> Username</label>
            <input type="text" name="username" placeholder="Enter username" required style="padding-left: 15px;">
        </div>

        <div class="form-group">
            <label style="font-size: 0.9rem; color: #666;"><i class="fas fa-lock"></i> Password</label>
            <input type="password" name="password" placeholder="Enter password" required style="padding-left: 15px;">
        </div>

        <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 10px; padding: 12px;">
            Login <i class="fas fa-sign-in-alt"></i>
        </button>
    </form>

    <div style="text-align: center; margin-top: 25px; font-size: 0.9rem; border-top: 1px solid #eee; padding-top: 20px;">
        Don't have an account? <a href="register.jsp" style="color: var(--primary); font-weight: bold; text-decoration: none;">Register</a>
        <br><br>
        <a href="index.jsp" style="color: #bbb; text-decoration: none; font-size: 0.85rem;"><i class="fas fa-arrow-left"></i> Back to Home</a>
    </div>
</div>
</body>
</html>
