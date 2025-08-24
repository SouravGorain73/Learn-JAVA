<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>P INFO</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
</head>
<body>
	<%
	String roll = request.getParameter("roll");
	String name = request.getParameter("name");
	String addyear = request.getParameter("addyear");
	String year = request.getParameter("year");
	String dept = request.getParameter("dept");
	String sem = request.getParameter("sem");
	%>
	<div style="border: 2px solid black; margin: 50px auto; width: 30%; text-align: center;border-radius: 10px">
		<h2 class="text-primary">PERSONAL DETAILS</h2>
		<form action="Show.jsp" method="post">
			<input type="text" class="form-control" name="phno" placeholder="ENTER THE PHONE NO:"/>
			<input type="text" class="form-control" name="email" placeholder="ENTER THE EMAIL"/>
			<input type="text" class="form-control" name="city" placeholder="ENTER THE CITY"/>
			<input type="hidden" name="roll" value="<%=roll %>"/>
			<input type="hidden" name="name" value="<%=name %>"/>
			<input type="hidden" name="addyear" value="<%=addyear %>"/>
			<input type="hidden" name="sem" value="<%=sem %>"/>
			<input type="hidden" name="dept" value="<%=dept %>"/>
			<input type="hidden" name="year" value="<%=year %>"/>
			<input style="margin: 5px auto" class="btn btn-outline-primary" type="submit" value="FINISH"/>
		</form>
	</div>
</body>
</html>