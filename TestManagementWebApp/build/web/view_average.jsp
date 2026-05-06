<%-- 
    Document   : view_average
    Created on : May 6, 2026, 1:15:31 AM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Average Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>View Average</h1>
        <p>
            Please press the button below to get average.
        </p>
        <form action="AverageServlet.do" method="GET">
            <table>
                <tr>
                    <td></td>
                    <td><input type="submit" value="GET AVERAGE"/></td>
                </tr>
            </table>
        </form>
    </body>
</html>
