<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Record</title>
</head>
<body>

<%

String sid = request.getParameter("id");

if(sid != null && !sid.equals(""))
{
    int id = Integer.parseInt(sid);

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/project",
        "root",
        "@LOvely4554");

    String query = "delete from project where id=?";
    PreparedStatement ps = con.prepareStatement(query);

    ps.setInt(1, id);

    int count = ps.executeUpdate();

    if(count > 0)
    {
    	out.println("<div style='text-align: center; background-color: rgb(49, 227, 9); padding-bottom:100px; border: 2px solid rgb(237, 102, 102);'>");
    	out.println("<h1 style=' text-align: center; padding-top:50px;'>Record Delete Successfully</h1>");

    	out.println("<button onclick='history.back()' style='  cursor: pointer; font-size: 16px;'>Go Back</button>");
    	out.println("</div>");

    }
    else
    {
        out.println("<h1>No ID Found</h1>");
    }

    con.close();
}
else
{
    out.println("<h1>Please Select an ID</h1>");
}

%>

</body>
</html>