<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <jsp:include page="Nav.jsp"></jsp:include>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
</head>
<body>
	<div style="border: 2px solid black; margin: 50px auto; width: 30%; text-align: center;border-radius: 10px">
		<h2 class="text-success">UPDATE FOOD DETAILS</h2>
		<form action="FoodUpdServe" method="post">
			<input type="text" class="form-control" name="fid" placeholder="ENTER THE FOOD ID"/>
			<input type="text" class="form-control" name="fname" placeholder="ENTER THE FOOD NAME"/>
			<input type="text" class="form-control" name="price" placeholder="ENTER THE FOOD PRICE"/>
			
			<input style="margin: 5px auto" class="btn btn-outline-success" type="submit" value="UPDATE"/>
		</form>
	</div>
</body>
</html>