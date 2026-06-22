<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.food.dao.FoodDAO" %>
<%@ page import="com.food.model.Food" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Save Food</title>
</head>
<body>

<%
String name = request.getParameter("name");
String p = request.getParameter("price");

if(name == null || p == null)
{
	out.println("<h3>Data not received from form</h3>");
	out.println("<a href='addFood.jsp'>Go Back</a>");
	return;
}

double price = Double.parseDouble(p);

Food f = new Food();
f.setName(name);
f.setPrice(price);

FoodDAO dao = new FoodDAO();

int result = dao.addFood(f);

if(result > 0)
{
%>

<h2>Food Added Successfully</h2>

<a href="addFood.jsp">Add More Food</a>
<br><br>

<a href="home.jsp">Home</a>

<%
}
else
{
%>

<h2>Food Not Added</h2>

<a href="addFood.jsp">Try Again</a>

<%
}
%>

</body>
</html>