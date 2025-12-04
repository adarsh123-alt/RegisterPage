<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"    
    %>
    <%@  page import=" jakarta.servlet.http.HttpSession "%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome Page</title>
<link rel="stylesheet" type="text/css" href="index.css">

<style>
   
   
</style>

</head>
<body>

<div class="container">
<% 
  HttpSession session1= request.getSession(false);

if(session1!=null && session1.getAttribute("username")!=null){
		String username=(String) session1.getAttribute("username");


%>
    <header style="font-size:32px; font-weight:bold; padding-bottom:20px;">
        <h1>Welcome to <%= username %>!</h1>
    </header>

    <h3>Hello User! You are successfully logged in.</h3>
    <p>Use the navigation below to continue:</p>
    <!-- LOGOUT BUTTON -->
    <br><br>
    <a href="logout.jsp" class="btn logout-btn">Logout</a>
</div>
<%
}
else{
	response.sendRedirect("login.jsp");
}
%>

<footer>
    © 2025 Registration Project | All Rights Reserved
</footer>

</body>
</html>

