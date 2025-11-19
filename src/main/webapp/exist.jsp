<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Duplicate Product ID</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f8f9fa;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .error-container {
        background: #fff;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        text-align: center;
        max-width: 450px;
    }

    h1 {
        color: #e74c3c;
        margin-bottom: 10px;
    }

    h2 {
        color: #555;
        margin-bottom: 20px;
    }

    a {
        display: inline-block;
        margin: 10px;
        padding: 12px 20px;
        border-radius: 8px;
        text-decoration: none;
        font-size: 16px;
        transition: 0.3s ease;
    }

    .add-btn {
        background: #27ae60;
        color: #fff;
    }

    .add-btn:hover {
        background: #219150;
    }

    .btn {
        background: #3498db;
        color: #fff;
    }

    .btn:hover {
        background: #2980b9;
    }
</style>

</head>
<body>
    <div class="error-container">
        <h1>⚠️ Product ID Already Exists</h1>
        <h2>Please enter a unique Product ID.</h2>

        <a href="index.jsp" class="add-btn">➕ Add New Product</a>
        <a href="viewall" class="btn">📦 View All Products</a>
    </div>
</body>
</html>
