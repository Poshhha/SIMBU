<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Menu</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">
</head>
<body>
<nav class="navbar">
    <a href="admin_home.jsp" class="brand"><i class="fas fa-arrow-left"></i> Dashboard</a>
    <div class="nav-links">
        <a href="LogoutServlet"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </div>
</nav>

<div class="container" style="padding-top: 30px;">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
        <h2><i class="fas fa-list"></i> Existing Menu</h2>
        <a href="add_menu.jsp" class="btn btn-primary"><i class="fas fa-plus"></i> Add Item</a>
    </div>

    <div class="table-container">
        <table>
            <thead>
            <tr>
                <th>Image</th>
                <th>Name</th>
                <th>Price</th>
                <th style="text-align: center;">Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="p" items="${products}">
                <tr>
                    <td>
                        <img src="${p.imageUrl}" width="60" height="60" style="object-fit:cover; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1);">
                    </td>
                    <td>
                        <strong>${p.name}</strong><br>
                        <span style="font-size: 0.8rem; color: #888;">ID: #${p.id}</span>
                    </td>
                    <td style="color: var(--primary); font-weight: bold;">RM ${p.price}</td>
                    <td style="text-align: center;">
                        <a href="EditProductServlet?id=${p.id}" class="btn-icon btn-edit" title="Edit">
                            <i class="fas fa-pen"></i>
                        </a>
                        <a href="DeleteProductServlet?id=${p.id}" class="btn-icon btn-delete" title="Delete" onclick="return confirm('Are you sure you want to delete this?')">
                            <i class="fas fa-trash"></i>
                        </a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
