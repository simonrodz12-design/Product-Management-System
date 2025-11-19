<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Signup Successful</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #6dd5ed, #2193b0);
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
        max-width: 420px;
        width: 90%;
    }

    h1 {
        color: #2ecc71;
        margin-bottom: 10px;
    }

    h2 {
        color: #333;
        font-weight: normal;
        margin-bottom: 20px;
    }

    button {
        padding: 12px 24px;
        background: #2ecc71;
        color: #fff;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background: #27ae60;
    }
</style>
</head>
<body>
    <div class="card">
        <h1>🎉 Sign Up Successful</h1>
        <h2>Welcome! Your account has been created.</h2>
        <a href="index.jsp">
            <button type="button">🔑 Sign In</button>
        </a>
    </div>
</body>
</html>
