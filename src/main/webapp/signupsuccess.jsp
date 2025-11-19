<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Account Created</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #a8edea, #fed6e3);
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .card {
        background: #fff;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        text-align: center;
        max-width: 400px;
        width: 90%;
    }

    h1 {
        color: #27ae60;
        margin-bottom: 20px;
    }

    .login-link {
        display: inline-block;
        padding: 12px 20px;
        background: #27ae60;
        color: white;
        text-decoration: none;
        border-radius: 8px;
        font-size: 16px;
        transition: background 0.3s ease;
    }

    .login-link:hover {
        background: #1e8449;
    }
</style>
</head>
<body>
    <div class="card">
        <h1>✅ Account Created Successfully</h1>
        <p>Welcome! You can now log in to your account.</p>
        <a href="index.jsp" class="login-link">🔑 Sign In</a>
    </div>
</body>
</html>
