<%@ page pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Developer Details</title>
        <style>
            body {
                font-family: Arial, sans-serif;
            }
            table.main-table {
                width: 100%;
                border-collapse: collapse;
                border: 2px solid #000;
            }
            table.main-table td {
                vertical-align: top;
                padding: 10px;
            }
            table.details-table {
                width: 100%;
                background: url('Images/d.jpg') no-repeat center center;
                background-size: cover;
                border-collapse: collapse;
            }
            table.details-table tr.header-row {
                background-color: #333333;
                color: white;
                text-align: center;
            }
            table.details-table td {
                padding: 10px;
            }
            h2 {
                margin: 0;
            }
            .header {
                background-color: #003366;
                color: white;
                padding: 10px;
                font-weight: bold;
            }
            .sidebar {
                background-color: #f0f0f0;
                padding: 10px;
                min-height: 300px;
            }
            .footer {
                background-color: #003366;
                color: white;
                text-align: center;
                padding: 10px 0;
                font-size: 14px;
            }
        </style>
    </head>
    <body>
        <table class="main-table" align="center" border="2">
            <tr>
                <td colspan="2">
                    <%@ include file="Header.jsp" %>
                </td>
            </tr>
            <tr>
                <td width="20%">
                    <%@ include file="Left.jsp" %>
                </td>
                <td width="80%" align="center">
                    <table class="details-table" border="0" align="center">
                        <tr class="header-row">
                            <td colspan="3">
                                <h2><u>Developer Details</u></h2>
                            </td>
                        </tr>
                        <tr><td colspan="3">&nbsp;</td></tr>
                        <tr>
                            <td><h2>Name: Divyanshu</h2></td>
                            <td>&nbsp;</td><td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td><h2>Class: MCA (2rd Semester)</h2></td>
                            <td>&nbsp;</td><td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td><h2>Email: divyanshu@gmail.com</h2></td>
                            <td>&nbsp;</td><td>&nbsp;</td>
                        </tr>
                    </table>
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