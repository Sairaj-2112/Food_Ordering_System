<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="java.sql.*" %>
<%@ page import="com.food.dao.FoodDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Food</title>
</head>
<body>
<h2>Food List</h2>
<table border="1">
<tr>
	<th>ID</th>
	<th>Name</th>
	<th>Price</th>
</tr>
<%
FoodDAO dao = new FoodDAO();
ResultSet rs = dao.getAllFood();

while(rs.next())
{
%>

<tr>
	<td><%= rs.getInt(1) %></td>
	<td><%= rs.getString(2) %></td>
	<td><%= rs.getDouble(3) %></td>
</tr>
<%
}
%>
</table>

<br><br>

<a href="home.jsp">Back</a>

</body>
</html>