<%@page import="java.sql.ResultSet"%>
<%@page import="master.dao.OrderDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <jsp:include page="NavClient.jsp" ></jsp:include>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ORDER REPORT</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
</head>
<body>
<div style="border: 2px solid black; margin: 50px auto; width: 45%; text-align: center;border-radius: 10px">
		<h2 class="text-success">ORDER DETAILS</h2>
		<table class="table table-hover table-striped table-bordered ">
			<thead class="table-dark">
				<tr>
					<th>ORDER ID</th>
					<th>ORDER DATE</th>
					<th>FOOD ID</th>
					<th>QUANTITY</th>
					<th>CUSTOMER ID</th>
				</tr>
			</thead>
			<%
			OrderDao fdao = new OrderDao();
			ResultSet rs = fdao.getData();
			if(rs.next())
			{
			%>
			<tbody>
				<tr>
					<td><%=rs.getInt(1) %></td>
					<td><%=rs.getDate(2) %></td>
					<td><%=rs.getString(3) %></td>
					<td><%=rs.getInt(4) %></td>
					<td><%=rs.getString(5) %></td>
				</tr>
			</tbody>
			<%
			}
			%>
		</table>
	</div>
</body>
</html>