<%@page import="master.dao.OrderDao"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="master.dao.FoodDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <jsp:include page="NavClient.jsp"></jsp:include>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>BILLING INFORMATION</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
</head>
<body>
	<div style="border: 2px solid black; margin: 50px auto; width: 30%; text-align: center;border-radius: 10px">
		<h2 class="text-success">BILLING INFORMATION</h2>
		<form action="Billing.jsp" method="post">
			<input type="text" class="form-control" name="uname" placeholder="ENTER THE USERNAME"/>
			
			<input style="margin: 5px auto" class="btn btn-outline-success" type="submit" value="GENERATE BILL"/>
		</form>
	</div>	
	<div style="border: 2px solid black; margin: 50px auto; width: 70%; text-align: center;border-radius: 10px">
		<h2 class="text-success">FOOD DETAILS</h2>
		<table class="table table-hover table-striped table-bordered ">
			<thead class="table-dark">
				<tr>
					<th>ORDER ID</th>
					<th>ORDER DATE</th>
					<th>FOOD ID</th>
					<th>ORDER NAME</th>
					<th>QUANTITY</th>
					<th>PRICE</th>
					<th>NET PRICE</th>
					<th>CUSTOMER ID</th>
				</tr>
			</thead>
			<%
			String uname = request.getParameter("uname");
			OrderDao odao = new OrderDao();
			ResultSet rs = odao.billing(uname);
			while(rs.next())
			{
			%>	
			<tbody>
				<tr>
					<td><%=rs.getInt(1) %></td>
					<td><%=rs.getDate(2) %></td>
					<td><%=rs.getString(3) %></td>
					<td><%=rs.getString(4) %></td>
					<td><%=rs.getInt(5) %></td>
					<td><%=rs.getDouble(6) %></td>
					<td><%=rs.getDouble(7) %></td>
					<td><%=rs.getString(8) %></td>
				</tr>
			</tbody>
			<%
			}
			%>
		</table>
	</div>
</body>
</html>