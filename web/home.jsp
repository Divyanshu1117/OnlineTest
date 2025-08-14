<%@page pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Online Test Purpose</title>
        <style>
            body {
                background: url('Images/bub1.jpg') no-repeat center center fixed;
                background-size: cover;
                color: black;
                font-family: Arial, sans-serif;
            }
            .content {
                text-align: center;
                max-width: 900px;
                margin: 20px auto;
                background: rgba(255,255,255,0.8);
                padding: 20px;
                border-radius: 10px;
            }
            .content h1 {
                font-style: italic;
                font-weight: bold;
                margin-bottom: 20px;
            }
            .content p {
                font-size: 1.2rem;
                line-height: 1.6;
            }
        </style>
    </head>
    <body>
        <table width="100%" align="center" border="2">
            <tr>
                <td colspan="2"><%@ include file="Header.jsp" %></td>
            </tr>
            <tr>
                <td width="10%"><%@ include file="Left.jsp" %></td>
                <td width="70%">
                    <div class="content">
                        <h1>The purpose of Online Test</h1>
                        <p>
                            The purpose of an Online Test is to determine how much you know and how well you know it. The Online test does not try to "grade" your knowledge; instead, it tries to determine what your current knowledge is. The administrator registers the users and assigns username and password to the users. The users after receiving username and password, login to their account and if they are having more than 60% of marks, the entire test would be in front of them. After completing the test, the result would be shown.
                        </p>
                    </div>
                </td>
            </tr>
            <tr>
                <td colspan="2"><%@ include file="Bottom.jsp" %></td>
            </tr>
        </table>
    </body>
</html>