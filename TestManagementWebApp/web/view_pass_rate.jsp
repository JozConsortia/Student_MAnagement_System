<%-- 
    Document   : view_pass_rate
    Created on : May 6, 2026, 12:46:16 AM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Pass Rate Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>View Pass rate</h1>
        <p>
            Please press the button below to get Pass rate
        </p>
        <form action="PassrateServlet.do" method="GET">
            <table>
                <tr>
                    <td></td>
                    <td><input type="submit" value="GET PASS RATE"/></td>
                </tr>
            </table>
        </form>
    </body>
</html>
