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
 * Servlet implementation class DeleteFitnessBatch
 */
@WebServlet("/DeleteFitnessBatch")
public class DeleteFitnessBatch extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DeleteFitnessBatch() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String name=request.getParameter("name");
		String email=request.getParameter("email");
		
		if(name!=null && email!=null && !name.isEmpty() && !email.isEmpty())
		{
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/vortexdanceacademy",
						                                     "root","root");
				PreparedStatement stmt=conn.prepareStatement("select id from fitnessbatch where name=? and email=?");
				stmt.setString(1, name);
				stmt.setString(2, email);
				ResultSet rs=stmt.executeQuery();
				int deletedId=-1;
				if(rs.next())
				{
					deletedId=rs.getInt("id");
				}
				rs.close();
				stmt.close();
				if(deletedId!=-1)
				{
				PreparedStatement stmt1=conn.prepareStatement("delete from fitnessbatch where id=?");
				stmt1.setInt(1,deletedId);
				stmt1.executeUpdate();
				stmt1.close();
				
				
				PreparedStatement stmt2=conn.prepareStatement("update fitnessbatch set id=id-1 where id>?");
				stmt2.setInt(1,deletedId);
				stmt2.executeUpdate();
				stmt2.close();
				
				
				
			}
				conn.close();
			}
			catch(Exception e)
			{
				e.printStackTrace();
			}
		}
		response.sendRedirect("FitnessBatchReports");
	}

	

}
