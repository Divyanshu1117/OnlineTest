<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>J S P Page</title>
        <style>
            a {
                color: #0000FF;
                text-decoration: none;
                font-weight: bold;
                transition: color 0.3s ease;
            }
            a:hover {
                text-decoration: underline;
                color:  #FF0000;
                ;
            }
            .navbar {
                background-color: #007BFF;
                padding: 8px;
            }
            .navbar td {
                padding: 5px 12px;
            }
            .footer {
                background-color: #222222;
                color: #f1f1f1;
                text-align: center;
                padding: 12px 0;
                font-size: 14px;
            }
        </style>

    </head>
    <body>
        <table width="100%" align="center" border="0">

            <tr class="navbar">
                <td>
                    <table align="left" border="1" cellpadding="5" cellspacing="0" style="border-collapse: collapse;">
                        <tr>
                            <td><a href="ChangePass.jsp">CHANGE PASSWORD</a></td>
                            <td><a href="Logout.jsp">LOGOUT</a></td>
                        </tr>
                    </table>
                </td>
            </tr>

            <tr>
                <td class="footer">
                    <h4>Copyright@2025, All Rights Reserved...</h4>
                </td>
            </tr>

        </table>
    </body>
</html>