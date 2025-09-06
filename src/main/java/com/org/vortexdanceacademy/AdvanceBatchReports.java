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
 * Servlet implementation class AdvanceBatchReports
 */
@WebServlet("/AdvanceBatchReports")
public class AdvanceBatchReports extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AdvanceBatchReports() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String nameFilter=request.getParameter("name");
		ArrayList<Advance>advance=new ArrayList<>();
		ArrayList<String>nameList=new ArrayList<>();
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/vortexdanceacademy","root","root");
			PreparedStatement stmt;
			if(nameFilter!=null && !nameFilter.trim().isEmpty())
			{
				stmt=conn.prepareStatement("select * from advancebatch where name=?");
				stmt.setString(1, nameFilter);
			}
			else
			{
				stmt=conn.prepareStatement("select * from advancebatch");
			}
			ResultSet rs=stmt.executeQuery();
			while(rs.next())
			{
				Advance a=new Advance();     
				a.setId(rs.getInt("id"));
				a.setDate(rs.getDate("date"));
				a.setName(rs.getString("name"));
				a.setDob(rs.getDate("dob"));
				a.setAge(rs.getInt("age"));
				a.setGender(rs.getString("gender"));
				a.setEmail(rs.getString("email"));
				a.setAddress(rs.getString("address"));
				a.setPhoneNo(rs.getString("phoneNo"));			
				advance.add(a);
			}
			rs.close();
			stmt.close();
			
			PreparedStatement stmt1=conn.prepareStatement("select DISTINCT name from advancebatch");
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
		request.setAttribute("advance",advance);
		request.setAttribute("nameList",nameList );
		request.getRequestDispatcher("/AdvanceBatchReports.jsp").forward(request, response);
	}
	
}
