<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    session.invalidate();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Logout</title>
        <meta http-equiv="refresh" content="3; URL=../LoginForm.jsp">
    </head>
    <body>
        <p>You have been logged out successfully.</p>
        <p>Redirecting to login page...</p>
    </body>
</html>