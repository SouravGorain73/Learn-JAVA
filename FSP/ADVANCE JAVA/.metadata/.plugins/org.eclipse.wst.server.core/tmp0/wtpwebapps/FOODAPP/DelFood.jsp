<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <jsp:include page="Nav.jsp"></jsp:include>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DELETE FOOD</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
</head>
<body>
	<div style="border: 2px solid black; margin: 50px auto; width: 30%; text-align: center;border-radius: 10px">
		<h2 class="text-success">DELETE FOOD</h2>
		<form action="FoodDelServe" method="post">
			<input type="text" class="form-control" name="fid" placeholder="ENTER THE FOOD ID"/>
			
			<input style="margin: 5px auto" class="btn btn-outline-success" type="submit" value="DELETE"/>
		</form>
	</div>
</body>
</html>