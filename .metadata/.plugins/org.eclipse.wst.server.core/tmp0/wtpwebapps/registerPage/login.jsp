<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
<div class="container">
        <h2>Create Your Account</h2>
        <form action="LoginServlet" method="post">
            <input type="text" id="username" name="username" placeholder="Enter Username" required />
            <input type="password" id="password" name="password"  placeholder="Enter Password" required />
            
            <button class="btn" type="submit">LOGIN</button>
        </form>
        
        <a href="index.html" class="back">Back to Home</a>
    </div>
   
</body>
</html>