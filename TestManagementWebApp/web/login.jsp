<%-- 
    Document   : login
    Created on : May 6, 2026, 2:48:40 AM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>login Page</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <h1>Login</h1>
        <p>
            Please provide your login credentials below.
        </p>
        <form action="j_security_check" method="POST">
            <table>
                <tr>
                    <td>Username: </td>
                    <td><input type="text" name="j_username"/></td>
                </tr>
                <tr>
                    <td>Password: </td>
                    <td><input type="text" name="j_password"/></td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" name="Login"/></td>
                </tr>
            </table>
        </form>
    </body>
</html>
