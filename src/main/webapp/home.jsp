<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home - Product Management</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #89f7fe, #66a6ff);
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .container {
        background: white;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0px 8px 20px rgba(0,0,0,0.2);
        text-align: center;
        max-width: 400px;
        width: 90%;
    }

    h3 {
        color: #333;
        margin-bottom: 10px;
    }

    h4 {
        color: #28a745;
        margin-bottom: 25px;
        font-size: 20px;
    }

    .btn, .add-btn {
        display: inline-block;
        padding: 12px 20px;
        margin: 5px;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        text-decoration: none;
        color: white;
        transition: background 0.3s ease;
    }

    .add-btn {
        background: #007BFF;
    }

    .add-btn:hover {
        background: #0056b3;
    }

    .btn {
        background: #28a745;
    }

    .btn:hover {
        background: #218838;
    }
</style>
</head>
<body>
    <div class="container">
        <h3>🏠 Home Page</h3>
        <h4>✅ Product Added Successfully</h4>
        <a href="addproduct.jsp" class="add-btn">➕ Add New Product</a>
        <a href="viewall" class="btn">📦 View All Products</a>
    </div>
</body>
</html>
