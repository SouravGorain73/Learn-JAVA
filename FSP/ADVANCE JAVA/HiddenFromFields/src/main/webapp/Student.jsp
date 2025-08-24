<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>STUDENT</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
</head>
<body>
	<div style="border: 2px solid black; margin: 50px auto; width: 30%; text-align: center;border-radius: 10px">
		<h2 class="text-primary">STUDENT DETAILS</h2>
		<form action="Semester.jsp" method="post">
			<input type="text" class="form-control" name="roll" placeholder="ENTER THE ROLLNO:"/>
			<input type="text" class="form-control" name="name" placeholder="ENTER THE NAME"/>
			<input type="text" class="form-control" name="addyear" placeholder="ENTER THE ADMISSION YEAR"/>
			<input style="margin: 5px auto" class="btn btn-outline-primary" type="submit" value="CONTINUE"/>
		</form>
	</div>
</body>
</html>