<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Edit Questions</title>
        <%
            String user = (String) session.getAttribute("user");
            if (user == null || user.equals("")) {
                response.sendRedirect("../LoginForm.jsp");
                return;
            }
        %>
    </head>
    <body>
        <form method="post" action="Edit1.jsp">
            <table width="100%" align="center" border="2">
                <tr>
                    <td colspan="2"><%@ include file="Header.jsp" %></td>
                </tr>
                <tr>
                    <td width="10%"><%@ include file="Left.jsp" %></td>
                    <td width="90%" align="center" valign="top">
                        <table width="100%" align="center" border="0" style="background-image: url('Images/bub1.jpg'); background-size: cover;">
                            <tr bgcolor="#333333">
                                <td align="center">
                                    <h2 style="color:white;"><u><i>Editing of Question</i></u></h2>
                                </td>
                            </tr>
                            <tr>
                                <td align="center">
                                    <select name="s1">
                                        <option value="">...SELECT...</option>
                                        <option value="Aptitude">Aptitude</option>
                                        <option value="Reasoning">Reasoning</option>
                                        <option value="Networking">Networking</option>
                                        <option value="Technical">Technical</option>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <td align="center" style="padding-top: 10px;">
                                    <input type="submit" name="bt1" value="Show">
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>               
                <tr>
                    <td colspan="2"><%@ include file="Bottom.jsp" %></td>
                </tr>
            </table>
        </form>
    </body>
</html>