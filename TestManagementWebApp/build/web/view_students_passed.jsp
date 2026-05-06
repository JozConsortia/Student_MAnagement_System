<%-- 
    Document   : view_students_passed
    Created on : May 6, 2026, 12:02:05 AM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Student who passed Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>View Student who passed</h1>
        <p>
            Please click the button below to view student who passed.
        </p>
        <form action="GetPassedServlet.do" method="GET">
            <table>
                <tr>
                    <td></td>
                    <td><input type="submit" value="GET STUDENTS"/></td>
                </tr>
            </table>
        </form>
    </body>
</html>
