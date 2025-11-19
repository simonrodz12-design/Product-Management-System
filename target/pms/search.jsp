<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Products</title>
<style>
    table {
        border-collapse: collapse;
        width: 70%;
        margin: 20px auto;
    }
    th, td {
        border: 1px solid #ddd;
        padding: 10px;
        text-align: center;
    }
    th {
        background-color: #007BFF;
        color: white;
    }
    button {
        padding: 5px 12px;
        border: none;
        border-radius: 4px;
        background: #dc3545;
        color: white;
        cursor: pointer;
    }
    button:hover {
        background: #b02a37;
    }
    .update-btn {
    background-color: #28a745; /* Bootstrap green */
    color: white;
    padding: 6px 12px;
    border: none;
    border-radius: 4px;
    cursor: pointer;
}
.update-btn:hover {
    background-color: #218838; /* Darker green on hover */
}
    
</style>
</head>
<body>

<h2 style="text-align:center;">📦 Product List</h2>

<table>
<tr>
    <th>Id</th>
    <th>Name</th>
    <th>Price</th>
    <th>Brand</th>
    <th colspan="2">Actions</th>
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
    <td><a href="deleteproduct?id=<%= res.getInt(1) %>"><button type="button">Delete</button></a></td>
    <td><a href="editproduct?id=<%= res.getInt(1) %>"><button type="button" class="update-btn">Update</button></a>
</td>

</tr>
<%
    }
%>
</table>

</body>
</html>
