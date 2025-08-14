<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>View Result</title>
    </head>
    <body>
        <table width="100%" align="center" border="2">
            <tr>
                <td colspan="2"><%@ include file="Header.jsp" %></td>
            </tr>
            <tr>
                <td width="10%"><%@ include file="Left.jsp" %></td>
                <td width="90%" valign="top">
                    <form method="post" action="ViewResult.jsp">
                        <table width="100%" align="center" border="1" style="background-image: url('Images/bub1.jpg'); background-size: cover;">
                            <tr bgcolor="#333333">
                                <td align="center" colspan="4" style="color: white;"><h2>View Result</h2></td>
                            </tr>
                            <tr><td colspan="4">&nbsp;</td></tr>
                            <tr>
                                <td align="center">Sr. No.</td>
                                <td align="center">Student Name</td>
                                <td align="center">Correct Answer</td>
                                <td align="center">Incorrect Answer</td>
                            </tr>
                            <%
                                Connection c1 = null;
                                PreparedStatement pst = null;
                                ResultSet rs = null;
                                try {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    c1 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC", "root", "");
                                    pst = c1.prepareStatement("SELECT * FROM placeresult");
                                    rs = pst.executeQuery();
                                    while (rs.next()) {
                            %>
                            <tr>
                                <td align="center"><%= rs.getString(1)%></td>
                                <td align="center"><%= rs.getString(2)%></td>
                                <td align="center"><%= rs.getString(3)%></td>
                                <td align="center"><%= rs.getString(4)%></td>
                            </tr>
                            <%
                                    }
                                } catch (Exception e) {
                                    out.println("Error: " + e.getMessage());
                                } finally {
                                    try {
                                        if (rs != null) {
                                            rs.close();
                                        }
                                    } catch (Exception ignored) {
                                    }
                                    try {
                                        if (pst != null) {
                                            pst.close();
                                        }
                                    } catch (Exception ignored) {
                                    }
                                    try {
                                        if (c1 != null) {
                                            c1.close();
                                        }
                                    } catch (Exception ignored) {
                                    }
                                }
                            %>
                        </table>
                    </form>
                </td>
            </tr>
            <tr>
                <td colspan="2"><%@ include file="Bottom.jsp" %></td>
            </tr>
        </table>
    </body>
</html>