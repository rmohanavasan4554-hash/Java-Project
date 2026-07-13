<%@page import="java.sql.DriverManager"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%


String fname = request.getParameter("fname");
String lname = request.getParameter("lname");
int age = Integer.parseInt(request.getParameter("age"));
long number = Long.parseLong(request.getParameter("number"));
String jd = request.getParameter("jd");

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/project","root","@LOvely4554");

String query ="insert into project(fname, lname, age, number, jd) values (?,?,?,?,?)";
PreparedStatement ps =con.prepareStatement(query);


ps.setString(1,fname);
ps.setString(2,lname);
ps.setInt(3, age);
ps.setLong(4, number);
ps.setString(5, jd);

int count=ps.executeUpdate();
out.println("<div style='text-align: center; background-color: rgb(49, 227, 9); padding-bottom:100px; border: 2px solid rgb(237, 102, 102);'>");
out.println("<h1 style=' text-align: center; padding-top:50px;'>Record Insertion Successfully</h1>");

out.println("<button onclick='history.back()' style='  cursor: pointer; font-size: 16px;'>Go Back</button>");
out.println("</div>");

%>


</body>
</html>