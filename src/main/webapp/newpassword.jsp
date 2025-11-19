<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reset Password</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #89f7fe, #66a6ff);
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

    h2 {
        color: #333;
        margin-bottom: 20px;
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
        border-color: #3498db;
        outline: none;
        box-shadow: 0 0 6px rgba(52,152,219,0.3);
    }

    button {
        width: 100%;
        padding: 12px;
        margin-top: 15px;
        background: #3498db;
        color: white;
        font-size: 16px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background: #2980b9;
    }

    .tip {
        margin-top: 15px;
        font-size: 14px;
        color: #555;
        text-align: left;
        background: #f8f8f8;
        border-left: 4px solid #f39c12;
        padding: 10px;
        border-radius: 6px;
    }
</style>
</head>
<body>
    <div class="card">
        <h2>🔒 Reset Your Password</h2>
        <form action="password" method="post">
            <input type="hidden" name="username" value="<%= request.getAttribute("username") %>">
            
            <input type="password" id="password" name="password" placeholder="Enter new password" required>
            <input type="password" id="repassword" name="repassword" placeholder="Re-enter new password" required>
            
            <button type="submit">✅ Update Password</button>
        </form>

        <div class="tip">
            Password must contain at least:  
            • 8 characters  
            • One uppercase and lowercase letter  
            • One number  
            • One special character (!@#$%)  
        </div>
    </div>
</body>
</html>
