<%@ page import="java.sql.*" %>

<html>
<head>
<title>Employee List</title>
<style>
table{
    border-collapse: collapse;
    width: 100%;
}
th, td{
    border: 2px solid red;
    padding: 10px;
    text-align: center;
}
th{
    background-color: orange;
}
td{
    background-color: lightgreen;
}
</style>
</head>
<body>

<h2 align="center">Employee Details</h2>

<table>
<tr>
    <th>ID</th>
    <th>First Name</th>
    <th>Last Name</th>
    <th>Age</th>
    <th>Phone Number</th>
    <th>Join Date</th>
</tr>

<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/project",
        "root",
        "@LOvely4554"
    );

    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT * FROM project");

    while(rs.next()){
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("fname") %></td>
    <td><%= rs.getString("lname") %></td>
    <td><%= rs.getInt("age") %></td>
    <td><%= rs.getString("number") %></td>
    <td><%= rs.getDate("jd") %></td>
</tr>




<%


    }

    rs.close();
    stmt.close();
    con.close();
}
catch(Exception e){
    out.println(e);
}
%>



</table>
<%
out.println("<div style='text-align:center; margin-top:20px;'>");
out.println("<button onclick='history.back()' style='cursor:pointer; font-size:16px; padding:10px 20px;'>Go Back</button>");
out.println("</div>");
%>

</body>
</html>