<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Password Error</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #ff9a9e, #fecfef);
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

    h2 {
        color: #e74c3c;
        margin-bottom: 10px;
    }

    h3 {
        color: #333;
        margin-bottom: 20px;
    }

    button {
        padding: 10px 20px;
        background: #e74c3c;
        color: #fff;
        border: none;
        border-radius: 8px;
        font-size: 14px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background: #c0392b;
    }
</style>
</head>
<body>
    <div class="card">
        <h2>❌ Passwords Do Not Match</h2>
        <h3>Please enter both passwords correctly</h3>
        <a href="newpassword.jsp">
            <button type="button">🔄 Try Again</button>
        </a>
    </div>
</body>
</html>
