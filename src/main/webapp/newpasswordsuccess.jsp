<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Password Updated</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #a8e063, #56ab2f);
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

    p {
        color: #333;
        font-size: 16px;
        margin-bottom: 20px;
    }

    button {
        padding: 12px 20px;
        background: #27ae60;
        color: #fff;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background: #1e8449;
    }
</style>
</head>
<body>
    <div class="card">
        <h1>✅ Password Updated Successfully</h1>
        <p>Your password has been reset. You can now sign in with your new credentials.</p>
        <a href="index.jsp">
            <button type="button">🔑 Sign In</button>
        </a>
    </div>
</body>
</html>
