<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f9;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        height: 100vh;
        margin: 0;
    }
    h3 {
        color: #333;
    }
    h4 {
        color: #28a745;
        margin-bottom: 30px;
    }
    .btn {
        padding: 12px 20px;
        background-color: #007BFF;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        text-decoration: none;
    }
    .btn:hover {
        background-color: #0056b3;
    }
</style>
</head>
<body>
    <h3>🏠 Home Page</h3>
    <h4>✅ Product Added Successfully</h4>
    <a href="addproduct.jsp" class="add-btn">➕ Add New Product</a>
    <a href="viewall" class="btn">📦 View All Products</a>
</body>
</html>