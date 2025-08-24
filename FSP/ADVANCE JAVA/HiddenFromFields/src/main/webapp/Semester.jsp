<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SEMESTER</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
</head>
<body>
	<%
	String roll = request.getParameter("roll");
	String name = request.getParameter("name");
	String addyear = request.getParameter("addyear");
	%>
	
	<div style="border: 2px solid black; margin: 50px auto; width: 30%; text-align: center;">
		<form action="Pinfo.jsp" method="post">
		<h2 class="text-primary">SEMESTER DETAILS</h2>
			<select class="form-control" name="sem">
				<option value="">CHOOSE SEM</option>
				<option value="1st SEM">1st SEM</option>
				<option value="2nd SEM">2nd SEM</option>
				<option value="3rd SEM">3rd SEM</option>
				<option value="4th SEM">4th SEM</option>
				<option value="5th SEM">5th SEM</option>
				<option value="6th SEM">6th SEM</option>
				<option value="7th SEM">7th SEM</option>
				<option value="8th SEM">8th SEM</option>
			</select>
			<select class="form-control" name="dept">
				<option value="">CHOOSE DEPARTMENT</option>
				<option value="CSE">CSE</option>
				<option value="IT">IT</option>
				<option value="ECE">ECE</option>
				<option value="ELECTRICAL">ELECTRICAL</option>
				<option value="MECHANICAL">MECHANICAL</option>
				<option value="CIVIL">CIVIL</option>
			</select>
			<select class="form-control" name="year">
				<option value="">CHOOSE YEAR</option>
				<option value="2023">2023</option>
				<option value="2024">2024</option>
				<option value="2025">2025</option>
				<option value="2026">2026</option>
			</select>
			<input type="hidden" name="roll" value="<%=roll %>"/>
			<input type="hidden" name="name" value="<%=name %>"/>
			<input type="hidden" name="addyear" value="<%=addyear %>"/>
			<input style="margin: 5px auto" class="btn btn-outline-primary" type="submit" value="CONTINUE"/>
		</form>
	</div>
</body>
</html>