<%@page import="java.sql.ResultSet"%>
<%@page import="master.dao.FoodDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <jsp:include page="NavClient.jsp"></jsp:include>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SEARCH FOOD</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
</head>
<body>
	<div style="border: 2px solid black; margin: 50px auto; width: 30%; text-align: center;border-radius: 10px">
		<h2 class="text-success">SEARCH FOOD</h2>
		<form action="SearchFoodClient.jsp" method="post">
			<input type="text" class="form-control" name="fid" placeholder="ENTER THE FOOD ID"/>
			
			<input style="margin: 5px auto" class="btn btn-outline-success" type="submit" value="SEACRH"/>
		</form>
	</div>
	<div style="border: 2px solid black; margin: 50px auto; width: 30%; text-align: center;border-radius: 10px">
		<h2 class="text-success">FOOD DETAILS</h2>
		<table class="table table-hover table-striped table-bordered ">
			<thead class="table-dark">
				<tr>
					<th>FOOD ID</th>
					<th>FOOD NAME</th>
					<th>PRICE</th>
				</tr>
			</thead>
			<%
			String fid = request.getParameter("fid");
			FoodDao fdao = new FoodDao();
			ResultSet rs = fdao.searchData(fid);
			if(rs.next())
			{
			%>
			<tbody>
				<tr>
					<td><%=rs.getString(1) %></td>
					<td><%=rs.getString(2) %></td>
					<td><%=rs.getDouble(3) %></td>
				</tr>
			</tbody>
			<%
			}
			%>
		</table>
	</div>
</body>
</html>