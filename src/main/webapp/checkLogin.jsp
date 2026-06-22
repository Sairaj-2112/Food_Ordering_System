<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
String uname = request.getParameter("uname");
String pass = request.getParameter("pass");
try
{
	Class.forName("com.mysql.cj.jdbc.Driver");

	Connection con = DriverManager.getConnection(
			"jdbc:mysql://localhost:3306/fooddb",
			"root",
			"strangerknows@042");

	PreparedStatement ps = con.prepareStatement(
			"select * from admin where username=? and password=?");

	ps.setString(1, uname);
	ps.setString(2, pass);

	ResultSet rs = ps.executeQuery();

	if(rs.next())
	{
		session.setAttribute("user", uname);
		response.sendRedirect("home.jsp");
	}
	else
	{
		out.println("<h3>Invalid Username or Password</h3>");
		out.println("<a href='login.jsp'>Try Again</a>");
	}
}
catch(Exception e)
{
	out.println(e);
}
%>

</body>
</html>