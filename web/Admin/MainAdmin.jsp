<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Administrator Panel</title>
        <style>
            body {
                margin: 0;
                font-family: Arial, sans-serif;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                border: 2px solid #000;
            }
            td {
                vertical-align: top;
            }
            td.left-column {
                width: 10%;
            }
            td.main-content {
                width: 90%;
                background: url('imagez/27.jpg') no-repeat center center;
                background-size: cover;
                display: flex;
                justify-content: center;
                align-items: center;
                color: #333;
                padding: 50px 80px 50px 80px;
                font-size: 32px;
                font-weight: bold;
                height: 400px;
                text-align: center;
            }

            h1 {
                font-style: italic;
                color: #222;
            }
        </style>
        <%
            try {
                String user = (String) session.getAttribute("user");
                if (user == null || user.trim().isEmpty()) {
                    response.sendRedirect("../LoginForm.jsp");
                    return;
                }
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            }
        %>
    </head>
    <body>
        <table>
            <tr>
                <td colspan="2">
                    <%@ include file="Header.jsp" %>
                </td>
            </tr>
            <tr>
                <td class="left-column">
                    <%@ include file="Left.jsp" %>
                </td>
                <td class="main-content">
                    <h1>Welcome to the Administrator Panel</h1>
                </td>
            </tr>
            <tr>
                <td colspan="2">
                    <%@ include file="Bottom.jsp" %>
                </td>
            </tr>
        </table>
    </body>
</html>