<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Document</title>


<style>
* {
	padding: 0px;
	margin: 0px;
}

.form1 {
	background-color: rgb(255, 170, 0);
	height: 200px;
	width: 100vw;
	display: flex;
	align-items: center;
	justify-content: center;
	border: 2px solid brown;
}

.all {
	text-align: center;
	display: block;
	position: absolute;
	margin-left: 120px;
	margin-bottom: 30px;
}

.show {
	position: relative;
	margin-top: 100px;
	margin-right: 290px;
}

.show input {
	width: 100px;
	height: 30px;
}

.form2 {
	background-color: pink;
	height: 350px;
	width: 100vw;
	align-items: center;
	justify-content: center;
	display: flex;
	border: 2px solid brown;
}

li h2 {
	width: 100%;
	padding-bottom: 10px;
	text-align: center;
}

li {
	padding-bottom: 20px;
}

li label {
	margin-right: 20px;
	display: inline-block;
	width: 200px;
	position: relative;
}

.d {
	margin-left: 10px;
}

li input {
	height: 20px;
}

.jd {
	width: 130px;
	text-align: center;
	border: 1px solid black;
	border-radius: 5px;
}

.sub {
	width: 100px;
	height: 30px;
}

.form3 {
	background-color: aqua;
	width: 100vw;
	height: 420px;
	padding-top: 10px;
	padding-bottom: 40px;
	display: flex;
	flex-direction: column;
	align-items: center;
	border: 2px solid rgb(204, 27, 27);
}

h2 {
	margin: 3 0px 10px;
}

.row {
	display: flex;
	align-items: center;
	margin-bottom: 40px;
}

.field {
	width: 60px;
}

.name {
	width: 100px;
	margin-left: 10px;
}

.value {
	margin-left: 50px;
}

.check {
	width: 20px;
	height: 20px;
}

.sub1 {
	margin-right: 290px;
	width: 100px;
	height: 30px;
}

.id {
	margin-right: 415px;
	margin-bottom: 10px;
}

.row input {
	height: 20px;
}

.form4 {
	height: 150px;
	text-align: center;
	margin-bottom: 5px;
	border: 2px solid brown;
	width:100vw;
}

.last {
	margin-top: 20px;
	margin-right: 420px;
}

.del {
	margin-right: 200px;
}

.last select {
	height: 30px;
	width: 30px;
}

.dele input {
	margin-top: 20px;
	margin-right: 270px;
	width: 100px;
	height: 30px;
}
</style>
</head>
<body>


	<form class="form2" action="Insert.jsp" method="post">


		<ul style="list-style-type: none;">
			<li><h2>Insert Record From:</h2></li>
			<li><label class="fname"> Enter Your First Name:</label>&nbsp;<input
				type="text" name="fname"></li>

			<li><label class="lname">Enter Your Last Name:</label> <input
				type="text" name="lname"></li>

			<li><label class="age">&emsp; &emsp; &emsp; &emsp;
					&emsp; &ensp; Age: </label> <input class="iage" type="text" name="age">
			</li>

			<li><label> Enter Mobile Number:</label> <input type="text"
				name="number"></li>

			<li><label class="d"> Enter Your join Date:</label> <input
				class="jd" type="date" name="jd"></li>

			<li><input class="sub" type="submit" value="submit"></li>

		</ul>


	</form>


	<form class="form3" action="Update.jsp" method="post">

		<h2>Update Record From:</h2>

					<select name="id">

    <option value="">id</option>

    <%
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/project",
            "root",
            "@LOvely4554");

        Statement st = con.createStatement();

        ResultSet rs = st.executeQuery("SELECT id FROM Project");

        while(rs.next()){
    %>

        <option value="<%= rs.getInt("id") %>">
            <%= rs.getInt("id") %>
        </option>

    <%
        }

        rs.close();
        st.close();
        con.close();
    }
    catch(Exception e){
        out.println(e);
    }
    %>

</select>

		<div class="row">
			<label class="field">Field</label> <input type="checkbox" name="fnameb"
				class="check"> <label class="name">First Name</label> <label
				class="value">Value:</label> <input type="text" class="txt" name="fname">
		</div>

		<div class="row">
			<label class="field">Field</label> <input type="checkbox" name="lnameb"
				class="check"> <label class="name">Last Name</label> <label
				class="value">Value:</label> <input type="text" class="txt" name="lname">
		</div>

		<div class="row">
			<label class="field">Field</label> <input type="checkbox" name="ageb"
				class="check"> <label class="name">Age</label> <label
				class="value">Value:</label> <input type="text" class="txt" name="age">
		</div>

		<div class="row">
			<label class="field">Field</label> <input type="checkbox" name="numberb"
				class="check"> <label class="name">Mobile Number</label> <label
				class="value">Value:</label> <input type="text" class="txt" name="number">
		</div>

		<div class="row" style="margin-right: 55px;">
			<label class="field">Field</label> <input type="checkbox" name="jd"
				class="check"> <label class="name">Join Date</label> <label
				class="value">Value:</label> <input type="date" class="txt" name="jd">
		</div>
		<input class="sub1" type="submit" value="submit">



	</form>



	<form class="form1" action="Display.jsp" method="get">
		<div class="all">
			<h2>Please Click The Below button To Get All Employee:</h2>
		</div>
		<div class="show">
			<input type="submit" name="submit" value="submit">
		</div>
	</form>

	<form style="background-color: yellow;" class="form4" action="Delete.jsp"
		method="post">
		<div class="del">
			<h2>Delete Record From:</h2>
		</div>
		<div class="last">
			<label >Id:</label> &ensp;
			<select name="id">

    <option value="">id</option>

    <%
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/project",
            "root",
            "@LOvely4554");

        Statement st = con.createStatement();

        ResultSet rs = st.executeQuery("SELECT id FROM Project");

        while(rs.next()){
    %>

        <option value="<%= rs.getInt("id") %>">
            <%= rs.getInt("id") %>
        </option>

    <%
        }

        rs.close();
        st.close();
        con.close();
    }
    catch(Exception e){
        out.println(e);
    }
    %>

</select>
			
		</div>
		<div class="dele">
			<input type="submit" name="submit" value="submit">
		</div>
	</form>

</body>
</html>