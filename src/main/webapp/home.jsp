<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%
	if(session.getAttribute("user")==null)
	{
    response.sendRedirect("login.jsp");
    return;
	}
	%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>
</head>
<body>

	<h1>Food Ordering System</h1>
	<a href="addFood.jsp">Add Food</a>
	<br><br>
	<a href="viewFood.jsp">View Food</a>
	<br><br>
	<a href="placeOrder.jsp">Place Order</a>
	<br><br>
	<a href="viewOrders.jsp">View Orders</a>
	<br><br>
	<a href="logout.jsp">LogOut</a>
	
	
</body>
</html>