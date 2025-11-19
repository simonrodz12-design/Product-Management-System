<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Sign In</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: #f4f6f9;
        display: flex;
        align-items: center;
        justify-content: center;
        height: 100vh;
        margin: 0;
    }
    .container {
        background: white;
        padding: 30px 40px;
        border-radius: 10px;
        box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
        width: 350px;
    }
    h1 {
        text-align: center;
        margin-bottom: 20px;
        color: #333;
    }
    label {
        display: block;
        margin-bottom: 5px;
        font-weight: bold;
        color: #555;
    }
    input {
        width: 100%;
        padding: 10px;
        margin-bottom: 15px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
    }
    button {
        width: 100%;
        padding: 12px;
        background: #007BFF;
        color: white;
        font-size: 16px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
    }
    button:hover {
        background: #0056b3;
    }
</style>
</head>
<body>
    <div class="container">
        <h1>📦 Register New Product</h1>
        <form action="signin" method="post">
            <label for="id">Product ID</label>
            <input type="text" id="id" name="id" placeholder="Enter product ID" required>

            <label for="name">Product Name</label>
            <input type="text" id="name" name="name" placeholder="Enter product name" required>

            <label for="price">Price</label>
            <input type="number" step="0.01" id="price" name="price" placeholder="Enter product price" required>

            <label for="brand">Brand</label>
            <input type="text" id="brand" name="brand" placeholder="Enter product brand" required>

            <a href="home.jsp"><button type="button">Submit</button></a>
        </form>
         <a href="viewall" class="btn">📦 View All Products</a>
    </div>
    
</body>
</html>