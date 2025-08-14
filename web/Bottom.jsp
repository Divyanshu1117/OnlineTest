<%@page pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>J S P Page</title>
        <style>
            body {
                margin: 0;
                font-family: Arial, sans-serif;
            }
            .navbar {
                background-color: #333333;
                padding: 10px;
            }
            .navbar a {
                color: white;
                text-decoration: none;
                margin-right: 15px;
                font-weight: bold;
            }
            .navbar a:hover {
                text-decoration: underline;
            }
            .footer {
                background-color: #003366;
                color: white;
                text-align: center;
                padding: 10px 0;
                font-size: 14px;
            }
            table {
                width: 100%;
                border-collapse: collapse;
            }
            td {
                padding: 5px 10px;
            }
        </style>
    </head>
    <body>

        <table border="0">
            <tr>
                <td>
                    <div class="navbar">
                        <a href="home.jsp">HOME</a>
                        <a href="LoginForm.jsp">LOGIN</a>
                        <a href="FeedbackForm.jsp">FEEDBACK</a>
                        <a href="Devloperdetails.jsp">DEVELOPER DETAILS</a>
                    </div>
                </td>
            </tr>
            <tr>
                <td>
                    <div class="footer">
                        &copy; 2025, All Rights Reserved...
                    </div>
                </td>
            </tr>
        </table>

    </body>
</html>