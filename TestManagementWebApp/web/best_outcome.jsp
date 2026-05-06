<%-- 
    Document   : best_outcome
    Created on : May 6, 2026, 1:35:39 AM
    Author     : Administrator
--%>

<%@page import="za.ac.tut.model.entity.Studnt"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Best Student Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Best Student Outcome</h1>
        <%
            Studnt student = (Studnt)request.getAttribute("student");
        %>
        <p>
            Below Are the details of the best performing student.
        </p>
        <table border="1" style="border-collapse: collapse">
            <tr>
                <td>ID</td>
                <td><%=student.getId()%></td>
            </tr>
            <tr>
                <td>Name</td>
                <td><%=student.getName()%></td>
            </tr>
            <tr>
                <td>Mark</td>
                <td><%=student.getMark()%></td>
            </tr>
        </table><br>
            <ul>
                <li><a href="menu.html">Menu</a></li>
                <li><a href="index.html">Home</a></li>
                <li><a href="LogoutServlet.do">Logout</a></li>
            </ul>
    </body>
</html>
