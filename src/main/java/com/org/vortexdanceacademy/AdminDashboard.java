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
/**
 * Servlet implementation class AdminDashboard
 */
@WebServlet("/AdminDashboard")
public class AdminDashboard extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AdminDashboard() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		int increaseCount=getFitnessBatch();
		request.setAttribute("increaseCount",increaseCount);
		
		int increaseCount1=getKidsBatch();
		request.setAttribute("increaseCount1", increaseCount1);
		
		int increaseCount2=getAdvanceBatch();
		request.setAttribute("increaseCount2", increaseCount2);
		
		int increaseCount3=getAdminCount();
		request.setAttribute("increaseCount3", increaseCount3);
		
		request.getRequestDispatcher("/AdminDashboard.jsp").forward(request,response);	
	}

	public int getFitnessBatch()
	{
		int count=0;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/vortexdanceacademy","root","root");
			System.out.println("DB Connected for FitnessBatch");
			PreparedStatement stmt=conn.prepareStatement("select COUNT(*) from fitnessbatch");
			ResultSet rs=stmt.executeQuery();
			if(rs.next())
			{
				count=rs.getInt(1);
				System.out.println("count for FitnessBatch:"+count);
			}
			else
			{
				System.out.println("Fitness Batch is Empty!!!!");
			}
			rs.close();
			stmt.close();
			conn.close();
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
			}
		return count;
}
	
	public int getKidsBatch()
	{
		int count=0;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/vortexdanceacademy","root","root");
			System.out.println("DB Connected for KidsBatch");
			PreparedStatement stmt=conn.prepareStatement("select COUNT(*) from kidsbatch");
			ResultSet rs=stmt.executeQuery();
			if(rs.next())
			{
				count=rs.getInt(1);
				System.out.println("count for Kids Batch:"+count);
			}
			else
			{
				System.out.println(" Kids Batch is Empty!!!!");
			}
			rs.close();
			stmt.close();
			conn.close();
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
			}
		return count;
	}
	
	public int getAdvanceBatch()
	{
		int count=0;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/vortexdanceacademy","root","root");
			System.out.println("DB Connected for AdvaceBatch");
			PreparedStatement stmt=conn.prepareStatement("select COUNT(*) from advancebatch");
			ResultSet rs=stmt.executeQuery();
			if(rs.next())
			{
				count=rs.getInt(1);
				System.out.println("count for AdvanceBatch:"+count);
			}
			else
			{
				System.out.println("Advance Batch is Empty!!!!");
			}
			rs.close();
			stmt.close();
			conn.close();
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
			}
		return count;	
	}
	
	public int getAdminCount()
	{
	 int count=0;
	 try {
		 Class.forName("com.mysql.cj.jdbc.Driver");
		 Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/vortexdanceacademy",
				             "root","root");
		System.out.println("Db Connected for Admin");
		 PreparedStatement stmt=conn.prepareStatement("select COUNT(*) from adminlogin");
		 ResultSet rs=stmt.executeQuery();
		 if(rs.next())
		 {
			 count=rs.getInt(1);
			 System.out.println("count for Admin:"+count);
		 }
		 else
		 {
			 System.out.println("Admin is Empty!!!!");
		 }
		 rs.close();
		 stmt.close();
		 conn.close();
	 }
	 catch(Exception e)
	 {
		e.printStackTrace();
		}
	 return count;
	}
}