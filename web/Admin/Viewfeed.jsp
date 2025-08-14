<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>View Feedback Form</title>
    </head>
    <body style="background-image: url('Images/bub1.jpg'); background-size: cover;">

        <table width="100%" align="center" border="2">
            <tr>
                <td colspan="2"><%@ include file="Header.jsp" %></td>
            </tr>

            <tr>
                <td width="10%"><%@ include file="Left.jsp" %></td>
                <td width="90%" valign="top">
                    <form method="post" action="Viewfeed.jsp">
                        <table width="100%" align="center" border="1">
                            <tr bgcolor="#333333">
                                <td align="center" colspan="7" style="color: white;">
                                    <h2><i><u>View Feedback Form</u></i></h2>
                                </td>
                            </tr>

                            <tr><td colspan="7">&nbsp;</td></tr>

                            <tr>
                                <td align="center">Fid</td>
                                <td align="center">First Name</td>
                                <td align="center">Last Name</td>
                                <td align="center">User Name</td>
                                <td align="center">Contact No.</td>
                                <td align="center">Comment</td>
                                <td align="center">Feed Date</td>
                            </tr>

                            <%
                                Connection c1 = null;
                                PreparedStatement pst = null;
                                ResultSet rs = null;
                                try {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    c1 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC", "root", "");
                                    pst = c1.prepareStatement("SELECT * FROM feedbacktb");
                                    rs = pst.executeQuery();

                                    while (rs.next()) {
                            %>
                            <tr>
                                <td align="center"><%= rs.getString(1)%></td>
                                <td align="center"><%= rs.getString(2)%></td>
                                <td align="center"><%= rs.getString(3)%></td>
                                <td align="center"><%= rs.getString(4)%></td>
                                <td align="center"><%= rs.getString(5)%></td>
                                <td align="center"><%= rs.getString(6)%></td>
                                <td align="center"><%= rs.getString(7)%></td>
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