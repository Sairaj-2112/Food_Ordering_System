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
<title>Place Your Order</title>
</head>

<body>

<h2>Place Your Order</h2>

<form action="saveOrder.jsp" method="post">

Food Name:
<input type="text" name="foodname" required>

<br><br>

Quantity:
<input type="number" name="quantity" required>

<br><br>

Total:
<input type="number" name="total" required>

<br><br>

<input type="submit" value="Place Order">

</form>

<br><br>

<a href="home.jsp">Back</a>

</body>
</html>