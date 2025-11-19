<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard - Product Management</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #89f7fe, #66a6ff);
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .container {
        background: #fff;
        padding: 40px;
        border-radius: 14px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        text-align: center;
        max-width: 500px;
        width: 90%;
        animation: fadeIn 0.6s ease-in-out;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(20px);}
        to {opacity: 1; transform: translateY(0);}
    }

    h2 {
        color: #27ae60;
        margin-bottom: 10px;
    }

    h1 {
        color: #333;
        margin-bottom: 30px;
    }

    .add-btn {
        display: inline-block;
        padding: 12px 20px;
        background: #3498db;
        color: white;
        text-decoration: none;
        border-radius: 8px;
        font-size: 16px;
        transition: 0.3s;
    }

    .add-btn:hover {
        background: #2980b9;
    }
</style>
</head>
<body>
    <div class="container">
        <h2>✅ Login Successful</h2>
        <h1>Welcome to Product Management System</h1>
        <a href="addproduct.jsp" class="add-btn">➕ Add New Product</a>
    </div>
</body>
</html>
