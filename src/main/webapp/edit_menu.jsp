<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Ice Kacang Shop</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">
</head>
<body>
<div class="centered-box">
    <div class="card">
        <h2>Edit Menu Item</h2>

        <form action="EditProductServlet" method="post" enctype="multipart/form-data">
            <input type="hidden" name="id" value="${p.id}">

            <input type="hidden" name="existingImage" value="${p.imageUrl}">

            <div class="form-group">
                <label>Name</label>
                <input type="text" name="name" value="${p.name}" required>
            </div>
            <div class="form-group">
                <label>Description</label>
                <input type="text" name="description" value="${p.description}">
            </div>
            <div class="form-group">
                <label>Price (RM)</label>
                <input type="number" step="0.01" name="price" value="${p.price}" required>
            </div>

            <div class="form-group" style="text-align: center;">
                <label>Current Image:</label>
                <img src="${p.imageUrl}" style="max-width: 100px; border-radius: 4px; border: 1px solid #ddd;">
            </div>

            <div class="form-group">
                <label>Change Image (Optional)</label>
                <input type="file" name="image" accept="image/*">
            </div>

            <button type="submit" class="btn btn-primary">Save Changes</button>
        </form>
        <br>
        <a href="AdminMenuServlet">Cancel</a>
    </div>
</div>
</body>
</html>
