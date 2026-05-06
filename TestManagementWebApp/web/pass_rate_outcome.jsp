<%-- 
    Document   : pass_rate_outcome
    Created on : May 6, 2026, 12:52:04 AM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Pass rate outcome</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Pass rate Outcome</h1>
        <%
            Double passrate = (Double) request.getAttribute("passrate");
        %>
        <p>
            Total pass rate is <%=passrate%>.
        </p>
         <ul>
            <li><a href="menu.html">Menu</a></li>
            <li><a href="index.html">Home</a></li>
            <li><a href="LogoutServlet.do">Logout</a></li>
        </ul>
    </body>
</html>
