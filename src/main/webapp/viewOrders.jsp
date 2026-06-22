<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.ResultSet" %>
<%@ page import="com.food.dao.OrderDAO" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Orders</title>
</head>
<body>

<h2>Order List</h2>

<table border="1">

<tr>
	<th>ID</th>
	<th>Food Name</th>
	<th>Quantity</th>
	<th>Total</th>
</tr>

<%
OrderDAO dao = new OrderDAO();

ResultSet rs = dao.getAllOrders();

while(rs.next())
{
%>

<tr>
	<td><%= rs.getInt(1) %></td>
	<td><%= rs.getString(2) %></td>
	<td><%= rs.getInt(3) %></td>
	<td><%= rs.getDouble(4) %></td>
</tr>

<%
}
%>

</table>

<br><br>

<a href="home.jsp">Back</a>

</body>
</html>