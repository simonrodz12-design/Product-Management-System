<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Products</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: #f4f6f9;
        margin: 0;
        padding: 20px;
    }

    h1 {
        text-align: center;
        color: #333;
        margin-bottom: 20px;
    }

    h2 {
        text-align: center;
        color: #555;
    }

    .container {
        max-width: 1200px;
        margin: auto;
    }

    .add-btn {
        display: inline-block;
        margin: 20px auto;
        padding: 12px 20px;
        background: #007BFF;
        color: white;
        border: none;
        border-radius: 6px;
        text-decoration: none;
        font-size: 16px;
        transition: background 0.3s ease;
    }

    .add-btn:hover {
        background: #0056b3;
    }

    form {
        text-align: center;
        margin-bottom: 20px;
    }

    input[type="text"] {
        padding: 10px;
        width: 300px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 14px;
        transition: border-color 0.3s ease;
    }

    input[type="text"]:focus {
        border-color: #007BFF;
        outline: none;
    }

    button[type="submit"] {
        padding: 10px 16px;
        background: #28a745;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 14px;
        cursor: pointer;
        transition: background 0.3s ease;
    }

    button[type="submit"]:hover {
        background: #218838;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background: white;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
    }

    th, td {
        padding: 12px 15px;
        text-align: center;
    }

    th {
        background-color: #007BFF;
        color: white;
        font-weight: bold;
    }

    tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    tr:hover {
        background-color: #f1f1f1;
    }

    .btn {
        padding: 8px 14px;
        margin: 2px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        color: white;
        font-size: 14px;
        transition: background 0.3s ease;
    }

    .update-btn {
        background-color: #28a745;
    }

    .update-btn:hover {
        background-color: #218838;
    }

    .delete-btn {
        background-color: #dc3545;
    }

    .delete-btn:hover {
        background-color: #c82333;
    }

    @media screen and (max-width: 768px) {
        table, th, td {
            font-size: 14px;
        }
        input[type="text"] {
            width: 80%;
        }
        .add-btn {
            font-size: 14px;
            padding: 10px;
        }
    }
</style>
</head>
<body>
<div class="container">
    <h1>📦 Product Management Dashboard</h1>

    <a href="addproduct.jsp" class="add-btn">➕ Add New Product</a>

    <h2>🔍 Search Product</h2>
    <form action="search" method="get">
        <input type="text" name="query" placeholder="Enter Product ID / Name / Brand">
        <button type="submit">Search</button>
    </form>

    <table>
        <tr>
            <th>Id</th>
            <th>Name</th>
            <th>Price</th>
            <th>Brand</th>
            <th>Actions</th>
        </tr>

        <%
            ResultSet res = (ResultSet) request.getAttribute("rs");
            while(res.next()){
        %>
        <tr>
            <td><%= res.getInt(1) %></td>
            <td><%= res.getString(2) %></td>
            <td>₹<%= res.getDouble(3) %></td>
            <td><%= res.getString(4) %></td>
            <td>
                <a href="editproduct?id=<%= res.getInt(1) %>">
                    <button class="btn update-btn">Edit</button>
                </a>
                <a href="deleteproduct?id=<%= res.getInt(1) %>">
                    <button type="button" class="btn delete-btn">Delete</button>
                </a>
            </td>
        </tr>
        <%
            }
        %>
    </table>
</div>
</body>
</html>
