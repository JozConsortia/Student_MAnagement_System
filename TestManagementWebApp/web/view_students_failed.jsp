<%-- 
    Document   : view_students_failed
    Created on : May 6, 2026, 12:24:47 AM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Student Failed Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Get Student Failed</h1>
        <p>
            Please click the button below to get all student that failed. 
        </p>
        <form action="FailedServlet.do" method="GET">
            <table>
                <tr>
                    <td></td>
                    <td><input type="submit" value="GET STUDENT"/></td>
                </tr>
            </table>
        </form>
    </body>
</html>
