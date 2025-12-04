<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"    
    %>
    <%@  page import=" jakarta.servlet.http.HttpSession "%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title></title>
<link rel="stylesheet" type="text/css" href="index.css">
</head>
<body>
<% 
  HttpSession session2= request.getSession(false);

if(session2!=null){
		session2.invalidate();
}
response.sendRedirect("index.html");

%>
</body>
</html>

