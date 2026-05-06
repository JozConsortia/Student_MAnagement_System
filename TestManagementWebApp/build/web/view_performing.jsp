<%-- 
    Document   : view_performing
    Created on : May 6, 2026, 1:26:13 AM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View best Student Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>View Best Performing Student</h1>
        <p>
            Please press the button to view best performing student.
        </p>
        <form action="BestServlet.do" method="GET">
            <table>
                <tr>
                    <td></td>
                    <td><input type="submit" value="GET BEST STUDENT"/></td>
                </tr>
            </table>
        </form>
    </body>
</html>
