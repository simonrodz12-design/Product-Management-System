<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Invalid Phone Number</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #f093fb, #f5576c);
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
        max-width: 400px;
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
        margin-bottom: 15px;
    }

    p {
        color: #555;
        font-size: 16px;
        margin-bottom: 20px;
    }

    .tip {
        font-size: 14px;
        color: #777;
        background: #f9f9f9;
        border-left: 4px solid #e67e22;
        padding: 10px;
        border-radius: 6px;
        margin-bottom: 20px;
    }

    a button {
        background-color: #e67e22;
        color: white;
        border: none;
        padding: 12px 20px;
        font-size: 16px;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
    }

    a button:hover {
        background-color: #ca6f1e;
    }
</style>
</head>
<body>
    <div class="card">
        <div class="icon">❌</div>
        <h1>Invalid Phone Number</h1>
        <p>The phone number you entered is not registered or is incorrect.</p>
        
        <div class="tip">
            Tip: Make sure you enter your <b>10-digit registered mobile number</b> without spaces or special characters.
        </div>

        <a href="forgotusername.jsp"><button type="button">🔄 Try Again</button></a>
    </div>
</body>
</html>
