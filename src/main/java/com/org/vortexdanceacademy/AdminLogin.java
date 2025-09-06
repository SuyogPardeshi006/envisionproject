package com.org.vortexdanceacademy;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class AdminLogin
 */
@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AdminLogin() {
        super();
        // TODO Auto-generated constructor stub
    }

protected void doGet(HttpServletRequest request,HttpServletResponse response)throws ServletException,IOException
{
	request.getRequestDispatcher("/AdminLogin.jsp").forward(request,response);
}
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String email = request.getParameter("email");
		String password = request.getParameter("password");

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/vortexdanceacademy", "root", "root");

			PreparedStatement stmt = conn.prepareStatement(
					"SELECT * FROM adminlogin WHERE email = ? AND password = ?");
			stmt.setString(1, email);
			stmt.setString(2, password);

			ResultSet rs = stmt.executeQuery();

			if (rs.next()) {
				HttpSession session = request.getSession();
				session.setAttribute("adminEmail", email); // store email for session
                
				// Redirect to admin dashboard
				response.sendRedirect("AdminDashboard");
			} else {
				// Set error message and return to login
				request.setAttribute("errorMsg", "Invalid Email or Password");
				request.getRequestDispatcher("AdminLogin.jsp").forward(request, response);
			}

			rs.close();
			stmt.close();
			conn.close();

		} catch (Exception e) {
			e.printStackTrace();
			request.setAttribute("errorMsg", "Server Error: " + e.getMessage());
			request.getRequestDispatcher("AdminLogin.jsp").forward(request, response);
		}
	}
}