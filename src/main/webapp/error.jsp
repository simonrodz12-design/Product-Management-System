<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Name Already Exists</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(120deg, #89f7fe, #66a6ff);
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .card {
        background: #fff;
        padding: 40px;
        border-radius: 16px;
        box-shadow: 0px 8px 25px rgba(0,0,0,0.2);
        text-align: center;
        max-width: 450px;
        width: 90%;
        animation: fadeIn 0.6s ease-in-out;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(20px);}
        to {opacity: 1; transform: translateY(0);}
    }

    .logo {
        font-size: 28px;
        font-weight: bold;
        color: #2980b9;
        margin-bottom: 15px;
    }

    .icon {
        font-size: 60px;
        color: #e74c3c;
        margin-bottom: 20px;
    }

    h2 {
        color: #e74c3c;
        font-size: 26px;
        margin: 0 0 10px 0;
    }

    h3 {
        color: #444;
        font-size: 18px;
        margin-bottom: 20px;
    }

    .tip {
        font-size: 14px;
        color: #777;
        background: #f8f8f8;
        border-left: 4px solid #3498db;
        padding: 10px;
        border-radius: 6px;
        margin-bottom: 25px;
    }

    button {
        background-color: #3498db;
        color: white;
        border: none;
        padding: 12px 20px;
        font-size: 16px;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s ease;
        margin: 8px;
    }

    button:hover {
        background-color: #2980b9;
        transform: scale(1.05);
    }

    a {
        text-decoration: none;
    }

    .secondary-link {
        display: block;
        margin-top: 15px;
        font-size: 14px;
        color: #555;
    }

    .secondary-link:hover {
        color: #2980b9;
    }
</style>
</head>
<body>
    <div class="card">
        <div class="logo">MyApp</div>
        <div class="icon">⚠️</div>
        <h2>User Name Already Exists</h2>
        <h3>Please try again with a different username</h3>
        
        <div class="tip">
            Tip: Choose a unique username with letters, numbers, or special characters 
            (e.g., <b>john_doe99</b>) to avoid duplication.
        </div>
        
        <a href="signup.jsp"><button type="button">🔄 Try Again</button></a>
        <a href="index.jsp"><button type="button">🏠 Go to Home</button></a>
        
        <a href="login.jsp" class="secondary-link">Already have an account? Login here</a>
    </div>
</body>
</html>
