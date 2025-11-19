<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Find User</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(120deg, #f6d365, #fda085);
        margin: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        background: #fff;
        padding: 35px;
        border-radius: 14px;
        box-shadow: 0px 8px 20px rgba(0,0,0,0.2);
        width: 100%;
        max-width: 380px;
        text-align: center;
    }

    h2 {
        margin-bottom: 20px;
        color: #333;
    }

    input {
        width: 100%;
        padding: 12px;
        margin: 12px 0;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 14px;
        transition: 0.3s;
    }

    input:focus {
        border-color: #f39c12;
        outline: none;
        box-shadow: 0 0 5px rgba(243, 156, 18, 0.4);
    }

    button {
        width: 100%;
        padding: 12px;
        margin-top: 15px;
        background: #e67e22;
        color: white;
        font-size: 16px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background: #ca6f1e;
    }

    .note {
        margin-top: 15px;
        font-size: 14px;
        color: #555;
    }

    .back-link {
        display: inline-block;
        margin-top: 12px;
        font-size: 14px;
        color: #2980b9;
        text-decoration: none;
    }

    .back-link:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>
    <div class="container">
        <h2>🔍 Find User</h2>
        <form action="finduser" method="post">
            <input type="text" id="find" name="find" placeholder="Enter phone number" required>
            <button type="submit">Submit</button>
        </form>
        <p class="note">Enter the registered phone number to find your account.</p>
        <a href="index.jsp" class="back-link">⬅ Back to Login</a>
    </div>
</body>
</html>
