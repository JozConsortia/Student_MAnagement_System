<%-- 
    Document   : average_outcome
    Created on : May 6, 2026, 1:20:06 AM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Average outcome Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Average outcome</h1>
        <%
            Double average = (Double) request.getAttribute("average");
        %>
        <p>
            The average is <%=average%>.
        </p>
        <ul>
            <li><a href="menu.html">Menu</a></li>
            <li><a href="index.html">Home</a></li>
            <li><a href="LogoutServlet.do">Logout</a></li>
        </ul>
    </body>
</html>
