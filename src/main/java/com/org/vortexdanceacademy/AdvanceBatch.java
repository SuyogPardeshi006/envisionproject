package com.org.vortexdanceacademy;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Properties;

import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


/**
 * Servlet implementation class FitnessBatch
 */
@WebServlet("/AdvanceBatch")
public class AdvanceBatch extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AdvanceBatch() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
        String nextId = request.getParameter("nextId");
        if (nextId == null || nextId.isEmpty()) {
            nextId = String.valueOf(getNextId()); // Call to private method
        }
		
		request.setAttribute("nextId",nextId);
		request.getRequestDispatcher("/AdvanceBatch.jsp").forward(request, response);
		}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
    
    @Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
		
		String date=request.getParameter("date");
		String name=request.getParameter("name");
		String dob=request.getParameter("dob");
		String age=request.getParameter("age");
		String gender=request.getParameter("gender");
		String email=request.getParameter("email");
		String address=request.getParameter("address");
		String phoneNo=request.getParameter("phoneNo");
		request.setAttribute("nameError", "Only letters and spaces are allowed");
		if(isEmailExists(email))
		{
			request.setAttribute("nextId", request.getParameter("nextId"));
			request.setAttribute("emailError", "Email Already Exist!!");
			request.setAttribute("date",date);
			request.setAttribute("name",name);
			request.setAttribute("dob", dob);
			request.setAttribute("age",age);
			request.setAttribute("gender", gender);
			request.setAttribute("address", address);
			request.setAttribute("email", email);
			request.setAttribute("phoneNo", phoneNo);
			request.getRequestDispatcher("/AdvanceBatch.jsp").forward(request, response);
			return;
		}
		int id=getNextId();	
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/vortexdanceacademy","root","root");
		PreparedStatement stmt=conn.prepareStatement("insert into advancebatch(id,date,name,dob,age,gender,email,address,phoneNo) values(?,?,?,?,?,?,?,?,?)");
		stmt.setInt(1,id);
		stmt.setString(2,date);
		stmt.setString(3,name);
		stmt.setString(4, dob);
		stmt.setString(5, age);
		stmt.setString(6, gender);
		stmt.setString(7, email);
		stmt.setString(8, address);
		stmt.setString(9,phoneNo);
		int i=stmt.executeUpdate();
		 stmt.close();
		    conn.close();
	    if(i>0)
	    {
	    	response.sendRedirect("AdvanceBatchSuccess.jsp");
	    
	    	String toUser=email;
	    	String toAdmin="suyogpardeshi06@gmail.com";
	    	
	    	ServletContext context=getServletContext();
	    	final String fromEmail=context.getInitParameter("email");
	    	final String password=context.getInitParameter("password");
	    	
	    	String subject="Advance Batch Registration Confirmation!!!";
	    	String userMessage="Dear "+name+"\n Thankyou for Registering for Advance Batch at Vortex Dance Academy\n"+
	    			            "Name:"+name+"\n"+
                                "Date Of Birth:"+dob+"\n"+
                                "Age:"+age+"\n"+
                                "Gender:"+gender+"\n"+
                                "Email:"+email+"\n"+
                                "Date:"+date+"\n"+
                                "Address:"+address+"\n"+
                                "PhoneNo:"+phoneNo;
	    	String adminMessage="\nNew Registration Received\n"+
	    	                      "Name:"+name+"\n"+
	    	                      "Date Of Birth:"+dob+"\n"+
	    	                      "Age:"+age+"\n"+
	    	                      "Gender:"+gender+"\n"+
	    	                      "Email:"+email+"\n"+
	    	                      "Date:"+date+"\n"+
	    	                      "Address:"+address+"\n"+
	    	                      "PhoneNo:"+phoneNo;
	    	Properties pro=new Properties();
	    	pro.put("mail.smtp.auth", "true");
	        pro.put("mail.smtp.starttls.enable","true");
	        pro.put("mail.smtp.host", "smtp.gmail.com");
	        pro.put("mail.smtp.port", "587");
	        
	        Session session=Session.getInstance(pro,new javax.mail.Authenticator() {
	        	protected PasswordAuthentication getPasswordAuthentication()
	        	{
	        		return new PasswordAuthentication(fromEmail,password);
	        	}
	        	
	        });
	        try {
	            // Send to user
	            Message messageToUser = new MimeMessage(session);
	            messageToUser.setFrom(new InternetAddress(fromEmail));
	            messageToUser.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toUser));
	            messageToUser.setSubject(subject);
	            messageToUser.setText(userMessage);
	            Transport.send(messageToUser);

	            // Send to admin
	            Message messageToAdmin = new MimeMessage(session);
	            messageToAdmin.setFrom(new InternetAddress(fromEmail));
	            messageToAdmin.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toAdmin));
	            messageToAdmin.setSubject("New Advance Batch Registration");
	            messageToAdmin.setText(adminMessage);
	            Transport.send(messageToAdmin);

	        } catch (MessagingException e) {
	            e.printStackTrace();  // You can log or handle this
	        }

	    			
	    }
	    else
	    {
	    	response.sendRedirect("AdvanceBatchError.jsp");
	    }
	   
		}
	catch(Exception e)
	{
		e.printStackTrace();
		
	}
	}
	
	public int getNextId()
	{
		int nextId=1;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/vortexdanceacademy","root","root");
		    PreparedStatement stmt=conn.prepareStatement("select MAX(id)+1 as nextId from advancebatch");
		    ResultSet rs=stmt.executeQuery();
		    if(rs.next())
		    {
		    	nextId=rs.getInt("nextId");
		    	if(rs.wasNull())
		    	{
		    		nextId=1;
		    	}
		    }
		    rs.close();
		    stmt.close();
		    conn.close();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return nextId;
	}
	
	private boolean isEmailExists(String email)
	{
	  boolean exist=false;
	  try {
		  Class.forName("com.mysql.cj.jdbc.Driver");
		  Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/vortexdanceacademy","root","root");
		  PreparedStatement stmt=conn.prepareStatement("select id from advancebatch where email=?");
		  stmt.setString(1, email);
		 ResultSet rs=stmt.executeQuery();
		 exist=rs.next();
		 rs.close();
		 stmt.close();
		 conn.close();
	  }
	  catch(Exception e)
	  {
		  e.printStackTrace();
	  }
	  return exist;
	}
	
}
