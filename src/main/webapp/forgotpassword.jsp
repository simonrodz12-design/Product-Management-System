<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forgot Password</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(120deg, #a18cd1, #fbc2eb);
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .container {
        background: #fff;
        padding: 35px;
        border-radius: 14px;
        box-shadow: 0px 8px 20px rgba(0,0,0,0.2);
        width: 100%;
        max-width: 400px;
        text-align: center;
    }

    h2 {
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
        border-color: #6a11cb;
        outline: none;
        box-shadow: 0 0 5px rgba(106,17,203,0.3);
    }

    button {
        width: 100%;
        padding: 12px;
        margin-top: 15px;
        background: #6a11cb;
        color: white;
        font-size: 16px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background: #4a0ea1;
    }

    .link-btn {
        margin-top: 20px;
        display: inline-block;
        padding: 10px 16px;
        background: #f39c12;
        color: white;
        font-size: 14px;
        border-radius: 8px;
        text-decoration: none;
        transition: 0.3s;
    }

    .link-btn:hover {
        background: #d68910;
    }

    h3 {
        margin: 20px 0 10px;
        font-size: 16px;
        color: #444;
    }
</style>
</head>
<body>
    <div class="container">
        <h2>🔒 Forgot Password</h2>
        <form action="newpassword" method="post">
            <input type="text" id="username" name="username" placeholder="Enter your Username" required>
            <input type="email" id="email" name="email" placeholder="Enter your Email" required>
            <input type="tel" id="phone" name="phone" placeholder="Enter your Phone Number" required>
            <button type="submit">Submit</button>
        </form>

        <h3>Forgot Username?</h3>
        <a href="forgotusername.jsp" class="link-btn">Recover Username</a>
    </div>
</body>
</html>
