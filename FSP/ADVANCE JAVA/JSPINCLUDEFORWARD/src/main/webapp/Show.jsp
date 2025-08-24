<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <jsp:include page="Img1.jsp"></jsp:include>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
</head>
<body>
	<%
	String pid = request.getParameter("pid");
	String pname = request.getParameter("pname");
	int pqty = Integer.parseInt(request.getParameter("pqty"));
	double price = Double.parseDouble(request.getParameter("price"));
	String company = request.getParameter("company");
	%>
	<h2 style="text-align: center" class="text-dark">PRODUCT ID: <%=pid %></h2>
	<h2 style="text-align: center" class="text-info">PRODUCT NAME: <%=pname %></h2>
	<h2 style="text-align: center" class="text-dark">PRODUCT QUANTITY: <%=pqty %></h2>
	<h2 style="text-align: center" class="text-info">PRODUCT PRICE: <%=price %></h2>
	<h2 style="text-align: center" class="text-dark">COMPANY NAME: <%=company %></h2>
</body>
</html>