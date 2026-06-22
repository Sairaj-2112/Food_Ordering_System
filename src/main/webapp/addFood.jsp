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
<title>Add Food</title>
</head>
<body>

<h2>Add Food</h2>

<form action="saveFood.jsp" method="post">

Food Name:
<input type="text" name="name">

<br><br>

Price:
<input type="text" name="price">

<br><br>

<input type="submit" value="Save Food">

</form>

</body>
</html>