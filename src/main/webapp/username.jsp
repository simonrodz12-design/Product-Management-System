<%@ page import="java.sql.ResultSet" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Username Found</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #f6d365, #fda085);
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
        box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        text-align: center;
        max-width: 400px;
        width: 90%;
    }

    h2 {
        color: #333;
        font-size: 22px;
        margin-bottom: 20px;
    }

    .username {
        font-weight: bold;
        color: #2c3e50;
        font-size: 20px;
    }

    button {
        padding: 12px 20px;
        background: #e67e22;
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background: #d35400;
    }

    .info {
        font-size: 14px;
        color: #555;
        margin-bottom: 20px;
    }
</style>
</head>
<body>
<%ResultSet res=(ResultSet)request.getAttribute("res"); %>
    <div class="card">
        <h2>Username Found</h2>
        <p class="info">Your registered username is:</p>

        <p class="username"><%= res.getString(1) %></p>

        <a href="forgotpassword.jsp"><button type="button">🔄 Forgot Password</button></a>
    </div>
</body>
</html>
