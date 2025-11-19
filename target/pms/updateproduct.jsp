<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Product</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: #f4f6f9;
    }

    .form-container {
        max-width: 400px;
        margin: 50px auto;
        padding: 20px;
        background: #fff;
        border: 1px solid #ddd;
        border-radius: 10px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.2);
    }

    .form-container h2 {
        text-align: center;
        color: #2c3e50;
        margin-bottom: 20px;
    }

    label {
        display: block;
        margin-top: 10px;
        font-weight: bold;
        color: #333;
    }

    input[type="text"],
    input[type="number"] {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        border-radius: 5px;
        border: 1px solid #bbb;
        font-size: 14px;
    }

    button {
        margin-top: 20px;
        width: 100%;
        padding: 10px;
        background: #27ae60;
        color: #fff;
        border: none;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
    }

    button:hover {
        background: #219150;
    }
</style>
</head>
<body>
  <div class="form-container">
        <h2>Update Product</h2>
        <%
            ResultSet res = (ResultSet) request.getAttribute("res");
        %>
        <form action="update" method="post">
            <label for="id">Product ID</label>
            <input type="text" name="id" value="<%=res.getInt(1) %>" readonly>

            <label for="name">Product Name</label>
            <input type="text" name="name" value="<%=res.getString(2) %>" >

            <label for="price">Price</label>
            <input type="number" step="0.01" name="price" value="<%=res.getDouble(3) %>" >

            <label for="brand">Brand</label>
            <input type="text" name="brand" value="<%=res.getString(4) %>" >

            <button type="submit">Update</button>
        </form>
    </div>

</body>
</html>