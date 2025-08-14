<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Welcome Page</title>
        <style>
            body {
                margin: 0;
                font-family: Arial, sans-serif;
            }
            .header-image {
                width: 100%;
                height: 150px;
                object-fit: cover;
            }
            .scrolling-text-container {
                background-color: #330033;
                color: white;
                overflow: hidden;
                white-space: nowrap;
                box-sizing: border-box;
                padding: 10px 0;
            }
            .scrolling-text {
                display: inline-block;
                padding-left: 100%;
                animation: scroll-left 15s linear infinite;
                font-size: 1.8em;
                font-style: italic;
                font-weight: bold;
            }
            @keyframes scroll-left {
                0% {
                    transform: translateX(0);
                }
                100% {
                    transform: translateX(-100%);
                }
            }
            .navbar {
                background-color: #333333;
                padding: 5px;
            }
            .navbar table {
                float: right;
                border-collapse: collapse;
            }
            .navbar td {
                padding: 8px 15px;
            }
            .navbar a {
                color: white;
                text-decoration: none;
                font-weight: bold;
            }
            .navbar a:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
        <table width="100%" border="0">
            <tr>
                <td>
                    <img src="Images/4.jpg" alt="Header Image" class="header-image" />
                </td>
            </tr>
            <tr>
                <td>
                    <div class="scrolling-text-container">
                        <div class="scrolling-text">Welcome to the Test</div>
                    </div>
                </td>
            </tr>
            <tr class="navbar">
                <td>
                    <table border="1" cellpadding="5" cellspacing="0">
                        <tr>
                            <td><a href="ChangePass.jsp">CHANGE PASSWORD</a></td>
                            <td><a href="Logout.jsp">LOGOUT</a></td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
    </body>
</html>