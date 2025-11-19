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
        font-family: Arial, sans-serif;
        background: #f4f6f9;
        margin: 20px;
    }
    h1 {
        text-align: center;
        color: #333;
    }
    table {
        width: 80%;
        margin: 20px auto;
        border-collapse: collapse;
        background: white;
        box-shadow: 0px 4px 8px rgba(0,0,0,0.1);
    }
    th, td {
        padding: 12px 15px;
        text-align: center;
        border: 1px solid #ddd;
    }
    th {
        background-color: #007BFF;
        color: white;
    }
    tr:nth-child(even) {
        background-color: #f9f9f9;
    }
    tr:hover {
        background-color: #f1f1f1;
    }
    .btn {
        padding: 6px 12px;
        margin: 2px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        color: white;
    }
    .update-btn {
        background-color: #28a745;
    }
    .delete-btn {
        background-color: #dc3545;
    }
    .add-btn {
        display: block;
        width: 200px;
        margin: 20px auto;
        padding: 10px;
        background: #007BFF;
        color: white;
        border: none;
        border-radius: 6px;
        text-align: center;
        text-decoration: none;
    }
    .add-btn:hover {
        background: #0056b3;
    }
</style>
</head>
<body>
<h1>📦 Product List</h1>

<a href="addproduct.jsp" class="add-btn">➕ Add New Product</a>
<h2>Search Product</h2>
<form action="search" >
    <input type="text" name="query" placeholder="Enter Product ID / Name / Brand" >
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
            <button class="btn update-btn">Edit product</button>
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
</body>
</html>