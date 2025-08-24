<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JSP DEMO</title>
</head>
<body>
	<%! public int multiply(int a, int b){
		return (a*b);
	}
	%>
	<%
	int x = 25;
	int y = 60;
	%>
	Result:<%=x+y %>
	<p> Output: <% out.println(x+y); %>	<!-- Implicit Operator -->
	<%=multiply(4, 5) %>
</body>

</html>