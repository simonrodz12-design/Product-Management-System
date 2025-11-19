<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Not Found</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #fbc2eb, #a6c1ee);
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .card {
        background: #fff;
        padding: 35px;
        border-radius: 14px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        text-align: center;
        max-width: 420px;
        width: 90%;
        animation: fadeIn 0.6s ease-in-out;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(20px);}
        to {opacity: 1; transform: translateY(0);}
    }

    .icon {
        font-size: 60px;
        color: #e74c3c;
        margin-bottom: 15px;
    }

    h1 {
        color: #e74c3c;
        font-size: 26px;
        margin-bottom: 10px;
    }

    h2 {
        color: #555;
        font-size: 18px;
        margin-bottom: 20px;
    }

    .tip {
        font-size: 14px;
        color: #777;
        background: #f9f9f9;
        border-left: 4px solid #3498db;
        padding: 10px;
        border-radius: 6px;
        margin-bottom: 20px;
    }

    .btn {
        display: inline-block;
        margin: 8px;
        padding: 12px 18px;
        border: none;
        border-radius: 8px;
        font-size: 15px;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn-primary {
        background: #3498db;
        color: white;
    }

    .btn-primary:hover {
        background: #2980b9;
    }

    .btn-secondary {
        background: #e67e22;
        color: white;
    }

    .btn-secondary:hover {
        background: #ca6f1e;
    }
</style>
</head>
<body>
    <div class="card">
        <div class="icon">⚠️</div>
        <h1>User Not Found</h1>
        <h2>Please check your details and try again</h2>

        <div class="tip">
            Tip: Ensure that you have entered the <b>correct username or registered email/phone</b>.
        </div>

        <a href="login.jsp"><button class="btn btn-primary">🔄 Try Again</button></a>
        <a href="forgotpassword.jsp"><button class="btn btn-secondary">🔑 Forgot Password</button></a>
    </div>
</body>
</html>
