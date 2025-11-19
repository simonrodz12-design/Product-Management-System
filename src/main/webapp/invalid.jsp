<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Invalid Login</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #f85032, #e73827);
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
        padding: 12px 20px;
        margin: 5px;
        background: #e74c3c;
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 14px;
        cursor: pointer;
        transition: background 0.3s ease;
    }

    button:hover {
        background: #c0392b;
    }

    .signup-btn {
        background: #3498db;
    }

    .signup-btn:hover {
        background: #2980b9;
    }
</style>
</head>
<body>
    <div class="card">
        <h2>❌ Invalid Credentials</h2>
        <h3>Please enter correct username and password</h3>
        <div>
            <a href="index.jsp"><button type="button">Try Again</button></a>
            <a href="signup.jsp"><button type="button" class="signup-btn">Sign Up</button></a>
        </div>
    </div>
</body>
</html>
