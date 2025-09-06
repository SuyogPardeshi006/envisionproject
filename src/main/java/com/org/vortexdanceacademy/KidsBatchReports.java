package com.org.vortexdanceacademy;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class KidsBatchReports
 */
@WebServlet("/KidsBatchReports")
public class KidsBatchReports extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public KidsBatchReports() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String nameFilter=request.getParameter("name");
		ArrayList<Kids>kids=new ArrayList<>();
		ArrayList<String>nameList=new ArrayList<>();
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/vortexdanceacademy","root","root");
			PreparedStatement stmt;
			if(nameFilter!=null && !nameFilter.trim().isEmpty())
			{
				stmt=conn.prepareStatement("select * from kidsbatch where name=?");
				stmt.setString(1, nameFilter);
			}
			else
			{
				stmt=conn.prepareStatement("select * from kidsbatch");
			}
			ResultSet rs=stmt.executeQuery();
			while(rs.next())
			{
				Kids k=new Kids();     
				k.setId(rs.getInt("id"));
				k.setDate(rs.getDate("date"));
				k.setName(rs.getString("name"));
				k.setDob(rs.getDate("dob"));
				k.setAge(rs.getInt("age"));
				k.setGender(rs.getString("gender"));
				k.setEmail(rs.getString("email"));
				k.setAddress(rs.getString("address"));
				k.setPhoneNo(rs.getString("phoneNo"));
				kids.add(k);
			}
			rs.close();
			stmt.close();
			
			PreparedStatement stmt1=conn.prepareStatement("select DISTINCT name from kidsbatch");
			ResultSet rs1=stmt1.executeQuery();
			while(rs1.next())
			{
				nameList.add(rs1.getString("name"));
			}
			stmt1.close();
			rs1.close();
			conn.close();
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		request.setAttribute("kids",kids);
		request.setAttribute("nameList",nameList );
		request.getRequestDispatcher("/KidsBatchReports.jsp").forward(request, response);
	}
	

}