<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>USER LOGIN</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
</head>
<body>
	<div style="border: 2px solid black; margin: 50px auto; width: 30%; text-align: center;border-radius: 10px">
		<h2 class="text-success">PURCHASE FORM</h2>
		<form action="ProductController.jsp" method="post">
			<input type="text" class="form-control" name="pid" placeholder="ENTER THE PRODUCT ID"/>
			<input type="text" class="form-control" name="pname" placeholder="ENTER THE PRODUCT NAME"/>
			<input type="text" class="form-control" name="pqty" placeholder="ENTER THE PRODUCT QUANTITY"/>
			<input type="text" class="form-control" name="price" placeholder="ENTER THE PRODUCT PRICE"/>
			
			<input style="margin-bottom: 10px; margin-top: 10px" class="btn btn-outline-danger" type="submit" value="PURCHASE"/>
		</form>
	</div>
</body>
</html>