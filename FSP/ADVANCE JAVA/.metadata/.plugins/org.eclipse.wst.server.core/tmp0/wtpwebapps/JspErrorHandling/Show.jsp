<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page language="java" errorPage="Error.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SHOW</title>
</head>
<body>
	<%
	int firstValue=Integer.parseInt(request.getParameter("input1"));
	int secondValue=Integer.parseInt(request.getParameter("input2"));
	%>
	<h2>RESULT:<%=firstValue/secondValue %></h2>
</body>
</html>