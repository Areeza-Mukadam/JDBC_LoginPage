<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.RequestDispatcher" %>
<html>
<head>
    <title>Welcome Page</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #74ebd5 0%, #ACB6E5 100%);
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background-color: #fff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.2);
            text-align: center;
            width: 350px;
        }
        h2 {
            color: #333;
            margin-bottom: 10px;
        }
        p {
            color: #555;
            margin-bottom: 20px;
        }
        a.logout-btn {
            display: inline-block;
            padding: 10px 20px;
            background-color: #ff4b5c;
            color: #fff;
            text-decoration: none;
            border-radius: 6px;
            transition: background-color 0.3s ease;
        }
        a.logout-btn:hover {
            background-color: #e63946;
        }
    </style>
</head>
<body>
<%
String user = (String)session.getAttribute("username");
if(user==null){
    request.setAttribute("error","Session expired");
    RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
    rd.forward(request,response);
    return;
}
%>
    <div class="container">
        <h2>Welcome, <%= user %>!</h2>
        <p>Login Successful using JDBC</p>
        <a href="Logout" class="logout-btn">Logout</a>
    </div>
</body>
</html>