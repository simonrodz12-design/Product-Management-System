<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #ffecd2, #fcb69f);
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .container {
        background: #fff;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        width: 100%;
        max-width: 400px;
        text-align: center;
    }

    h1 {
        margin-bottom: 20px;
        color: #333;
    }

    input {
        width: 100%;
        padding: 12px;
        margin: 10px 0;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 14px;
        transition: 0.3s;
    }

    input:focus {
        border-color: #ff7e5f;
        outline: none;
        box-shadow: 0 0 6px rgba(255,126,95,0.4);
    }

    button {
        width: 100%;
        padding: 12px;
        margin-top: 15px;
        background: #ff7e5f;
        color: white;
        font-size: 16px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background: #ff6a3b;
    }

    .login-link {
        margin-top: 15px;
        display: block;
        font-size: 14px;
        color: #333;
        text-decoration: none;
    }

    .login-link:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>
    <div class="container">
        <h1>📝 Sign Up</h1>
        <form action="newuser" method="post">
            <input type="text" id="username" name="username" placeholder="Enter username" required>
            <input type="password" id="password" name="password" placeholder="Enter password" required>
            <input type="email" id="email" name="email" placeholder="Enter email" required>
            <input type="tel" id="phone" name="phone" placeholder="Enter phone number" required>
            <button type="submit">Create Account</button>
        </form>
        <a href="index.jsp" class="login-link">Already have an account? Sign in</a>
    </div>
</body>
</html>
