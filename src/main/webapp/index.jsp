<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login / Sign Up</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #74ebd5, #9face6);
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .container {
        background: #fff;
        padding: 40px;
        border-radius: 16px;
        box-shadow: 0px 10px 25px rgba(0,0,0,0.2);
        width: 100%;
        max-width: 400px;
        text-align: center;
        animation: fadeIn 0.6s ease-in-out;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(20px);}
        to {opacity: 1; transform: translateY(0);}
    }

    h1 {
        margin-bottom: 25px;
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
        border-color: #6c63ff;
        outline: none;
        box-shadow: 0 0 6px rgba(108,99,255,0.3);
    }

    .btn {
        width: 100%;
        padding: 12px;
        margin-top: 15px;
        background: #6c63ff;
        color: white;
        font-size: 16px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn:hover {
        background: #574fd6;
    }

    .secondary-btn {
        width: 100%;
        padding: 12px;
        margin-top: 10px;
        background: #f39c12;
        color: white;
        font-size: 14px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
    }

    .secondary-btn:hover {
        background: #d68910;
    }

    .link-btn {
        display: block;
        margin-top: 15px;
        font-size: 14px;
        color: #2980b9;
        text-decoration: none;
    }

    .link-btn:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>
    <div class="container">
        <h1>🔑 Login / Sign Up</h1>
        <form action="user" method="post">
            <input type="text" id="username" name="username" placeholder="Enter Username" required>
            <input type="password" id="password" name="password" placeholder="Enter Password" required>
            <button type="submit" class="btn">Login</button>
        </form>

        <a href="signup.jsp"><button type="button" class="secondary-btn">Create New Account</button></a>
        <a href="forgotpassword.jsp" class="link-btn">Forgot Password?</a>
    </div>
</body>
</html>
