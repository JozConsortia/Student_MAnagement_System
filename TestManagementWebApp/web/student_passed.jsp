<%-- 
    Document   : student_passed
    Created on : May 6, 2026, 12:20:53 AM
    Author     : Administrator
--%>

<%@page import="java.util.List"%>
<%@page import="za.ac.tut.model.entity.Studnt"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Students who passed outcome</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Student who passed</h1>
        <%
            List<Studnt> students = (List<Studnt>) request.getAttribute("students");
        %>
        <p>
            Below is the list of all students who passed.
        </p>
        <table border="1" style="border-collapse: collapse">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Mark</th>
            </tr>
                <%
                    for(int index = 0; index < students.size(); index++){
                        Studnt student = students.get(index);
                        Long id = student.getId();
                        String name = student.getName();
                        Integer mark = student.getMark();
                        %>
                        <tr>
                        <td><%=id%></td>
                        <td><%=name%></td>
                        <td><%=mark%></td>
                        </tr>
                        <%
                    }
                %>
        </table>
        <ul>
            <li><a href="menu.html">Menu</a></li>
            <li><a href="index.html">Home</a></li>
            <li><a href="LogoutServlet.do">Logout</a></li>
        </ul>
    </body>
</html>
