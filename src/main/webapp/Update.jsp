<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@ page import="java.sql.*" %>


<%



int id = Integer.parseInt(request.getParameter("id"));
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/Project","root","@LOvely4554");
int count=0;
//FirstName Update

if(request.getParameter("fnameb") !=null && !request.getParameter("fname").trim().isEmpty()){
	
	String query = "update project set fname=? where id=?";
	
	PreparedStatement ps = con.prepareStatement(query);
	 ps.setString(1, request.getParameter("fname"));
	    ps.setInt(2, id);
	    
	  count=   ps.executeUpdate();
	
}
//LastName Update

if(request.getParameter("lnameb") !=null && !request.getParameter("lname").trim().isEmpty()){
	
	String query = "update project set lname=? where id=?";
	
	PreparedStatement ps = con.prepareStatement(query);
	 ps.setString(1, request.getParameter("lname"));
	    ps.setInt(2, id);
	    
	   count=  ps.executeUpdate();
	
}

//Age Update

if(request.getParameter("ageb") !=null && !request.getParameter("age").trim().isEmpty()){
	
	String query = "update project set age=? where id=?";
	
	PreparedStatement ps = con.prepareStatement(query);
	 ps.setString(1, request.getParameter("age"));
	    ps.setInt(2, id);
	    
	  count=   ps.executeUpdate();
	
}

//Number Update

if(request.getParameter("numberb") !=null && !request.getParameter("number").trim().isEmpty()){
	
	String query = "update project set number=? where id=?";
	
	PreparedStatement ps = con.prepareStatement(query);
	 ps.setString(1, request.getParameter("number"));
	    ps.setInt(2, id);
	    
	   count=  ps.executeUpdate();
	
}

//Number Update

if(request.getParameter("jdb") !=null && !request.getParameter("jd").trim().isEmpty()){
	
	String query = "update project set jd=? where id=?";
	
	PreparedStatement ps = con.prepareStatement(query);
	 ps.setString(1, request.getParameter("jd"));
	    ps.setInt(2, id);
	    
	    count= ps.executeUpdate();
	
}

if(count > 0)
{
	out.println("<div style='text-align: center; background-color: rgb(49, 227, 9); padding-bottom:100px; border: 2px solid rgb(237, 102, 102);'>");
	out.println("<h1 style=' text-align: center; padding-top:50px;'>Record Update Successfully</h1>");

	out.println("<button onclick='history.back()' style='  cursor: pointer; font-size: 16px;'>Go Back</button>");
	out.println("</div>");

}
else
{
    out.println("<h1>No ID Found</h1>");
}


%>


</body>
</html>