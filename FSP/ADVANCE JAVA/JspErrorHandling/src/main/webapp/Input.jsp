<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>INPUT PAGE</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
</head>
<body>
	<div style="border: 2px solid black; margin: 50px auto; width: 30%; text-align: center;border-radius: 10px">
		<h2 class="text-success">CALCULATION PAGE</h2>
		<form action="Show.jsp" method="post">
			<input type="text" class="form-control" name="input1" placeholder="ENTER THE FIRST NUMBER:"/>
			<input type="text" class="form-control" name="input2" placeholder="ENTER THE SECOND NUMBER"/>
			
			<input style="margin-bottom: 10px; margin-top: 10px" class="btn btn-outline-danger" type="submit" value="CALCULATE"/>
		</form>
	</div>
</body>
</html>