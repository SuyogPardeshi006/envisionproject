package com.org.vortexdanceacademy;

import java.io.IOException;
//import java.util.ArrayList;
//import java.util.List;
//import java.sql.Connection;
//import java.sql.DriverManager;
//import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.ArrayList;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
/**
 * Servlet implementation class FitnessBatchReports
 */
@WebServlet("/FitnessBatchReports")
public class FitnessBatchReports extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public FitnessBatchReports() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String nameFilter=request.getParameter("name");
		ArrayList<Fitness>fitness=new ArrayList<>();
		ArrayList<String>nameList=new ArrayList<>();
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/vortexdanceacademy","root","root");
			PreparedStatement stmt;
			if(nameFilter!=null && !nameFilter.trim().isEmpty())
			{
				stmt=conn.prepareStatement("select * from fitnessbatch where name=?");
				stmt.setString(1, nameFilter);
			}
			else
			{
				stmt=conn.prepareStatement("select * from fitnessbatch");
			}
			ResultSet rs=stmt.executeQuery();
			while(rs.next())
			{
				Fitness f=new Fitness();     
				f.setId(rs.getInt("id"));
				f.setDate(rs.getDate("date"));
				f.setName(rs.getString("name"));
				f.setDob(rs.getDate("dob"));
				f.setAge(rs.getInt("age"));
				f.setGender(rs.getString("gender"));
				f.setEmail(rs.getString("email"));
				f.setAddress(rs.getString("address"));
				f.setPhoneNo(rs.getString("phoneNo"));
				fitness.add(f);
			}
			rs.close();
			stmt.close();
			
			PreparedStatement stmt1=conn.prepareStatement("select DISTINCT name from fitnessbatch");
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
		request.setAttribute("fitness",fitness);
		request.setAttribute("nameList",nameList );
		request.getRequestDispatcher("/FitnessBatchReports.jsp").forward(request, response);
	}
	
	

}
