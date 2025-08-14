<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>J S P Page</title>
        <style>
            nav {
                background-color: #333333;
                padding: 10px;
            }
            nav a {
                color: white;
                text-decoration: none;
                margin-right: 10px;
            }
            nav a:hover {
                text-decoration: underline;
            }
            footer {
                background-color: #003366;
                text-align: center;
                padding: 10px;
                color: white;
            }
        </style>
    </head>
    <body>
        <nav>
            <a href="#">HOME</a> /
            <a href="StudForm.jsp">STUDENT INFORMATION</a> /
            <a href="question.jsp">QUESTION ADDITION</a> /
            <a href="QuesEdit.jsp">EDITING</a> /
            <a href="Viewfeed.jsp">VIEW FEEDBACK</a> /
            <a href="Viewstu.jsp">VIEW STUDENT INFORMATION</a> /
            <a href="ViewResult.jsp">VIEW RESULT</a> /
            <a href="Logout.jsp">LOGOUT</a>
        </nav>
        <footer>
            <h4>Copyright &copy; 2025, All Rights Reserved...</h4>
        </footer>
    </body>
</html>