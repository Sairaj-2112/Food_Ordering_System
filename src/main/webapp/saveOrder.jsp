<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.food.model.Order" %>
<%@ page import="com.food.dao.OrderDAO" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Save Order</title>
</head>
<body>

<%
String foodname = request.getParameter("foodname");
String q = request.getParameter("quantity");
String t = request.getParameter("total");

if(foodname == null || q == null || t == null)
{
	out.println("Data not received from form");
	return;
}

int quantity = Integer.parseInt(q);
double total = Double.parseDouble(t);

Order o = new Order();

o.setFoodname(foodname);
o.setQuantity(quantity);
o.setTotal(total);

OrderDAO dao = new OrderDAO();

int result = dao.placeOrder(o);

if(result > 0)
{
%>

<h2>Order Placed Successfully</h2>

<a href="placeOrder.jsp">Place Another Order</a>
<br><br>
<a href="home.jsp">Home</a>

<%
}
else
{
%>

<h2>Order Not Placed</h2>

<a href="placeOrder.jsp">Try Again</a>

<%
}
%>

</body>
</html>