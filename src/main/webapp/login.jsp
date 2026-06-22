<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h2>Please login</h2>
	<form action="loginservlet" method="post" >
	Username:
	<input type="text" name="uname" required>
	<br><br>
	Password:
	<input type="password" name="pass" required>	
	<br><br>
	<input type="submit" value="Login">
	</form>
	
</body>
</html>