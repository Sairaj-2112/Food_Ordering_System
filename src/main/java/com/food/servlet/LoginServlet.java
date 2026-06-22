package com.food.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.food.dao.DBConnection;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/loginservlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		System.out.println("serverlet");
		String str1=request.getParameter("uname");
		String str2=request.getParameter("pass");
		PrintWriter pw=response.getWriter();

	    
		try {

			Connection con = DBConnection.getConnection();

			PreparedStatement ps = con.prepareStatement(
					"select * from admin where username=? and password=?");

			ps.setString(1, str1);
			ps.setString(2, str2);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				HttpSession session = request.getSession();
				session.setAttribute("user", str1);
				
				response.setContentType("text/html");
				pw.print("<h1>Welcome to Food Ordering System</h1>");
				pw.println("<h3>Username : " + str1 + "</h3>");
			    //pw.println("<h3>Password : " + str2 + "</h3>");
				pw.println("<a href='home.jsp'>Home</a>");
				//.response.sendRedirect("home.jsp");

			} else {

				pw.println("Invalid Username or Password");
				pw.println("Try Again");
			}

		} catch (Exception e) {

			pw.println(e);
		}
	}


	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
