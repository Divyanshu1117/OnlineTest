<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Student Details</title>
    </head>
    <body>
        <form name="f1">
            <table width="100%" align="center" border="2">
                <tr>
                    <td colspan="2"><%@include file="Header.jsp" %></td>
                </tr>

                <tr>
                    <td width="20%"><%@include file="Left.jsp" %></td>
                    <td width="80%" align="center">

                        <p style="background-color:#666633; color:white; font-weight:bold; font-size:14pt; text-align:center;">
                            Student Detail
                        </p>

                        <table width="70%" border="2" align="center" cellpadding="5" cellspacing="0">
                            <tr>
                                <td colspan="8">&nbsp;</td>
                            </tr>

                            <tr style="font-weight:bold; text-align:center;">
                                <td>Roll No</td>
                                <td>First Name</td>
                                <td>Class</td>
                                <td>Stream</td>
                                <td>Semester</td>
                                <td>Percentage</td>
                                <td>Status</td>
                                <td>Click Here For Test</td>
                            </tr>

                            <%
                                Connection c1 = null;
                                PreparedStatement pst = null;
                                ResultSet rs = null;

                                try {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    c1 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb?useSSL=false&serverTimezone=UTC", "root", "");

                                    String username = (String) session.getAttribute("user");
                                    pst = c1.prepareStatement("SELECT * FROM stutb WHERE LOWER(UserName) = LOWER(?)");
                                    pst.setString(1, username);

                                    rs = pst.executeQuery();

                                    while (rs.next()) {
                                        int percentage = rs.getInt("Percentage");
                                        String resultStatus = rs.getString("ResultStatus");
                            %>
                            <tr align="center">
                                <td><%= rs.getString("RegID")%></td>
                                <td><%= rs.getString("FirstName")%></td>
                                <td><%= rs.getString("Class")%></td>
                                <td><%= rs.getString("Stream")%></td>
                                <td><%= rs.getString("Semester")%></td>
                                <td><%= percentage%></td>
                                <td><%= resultStatus%></td>
                                <td>
                                    <% if (percentage >= 60 && "All Clear".equals(resultStatus)) {%>
                                    <a href="PlaceTest.jsp?id=1&amp;id1=<%= rs.getString("FirstName")%>">Aptitude Test</a>
                                    <% } else { %>
                                    <font color="blue"><strong>Not Applicable for Test</strong></font>
                                    <% } %>
                                </td>
                            </tr>
                            <%
                                    }
                                } catch (Exception e) {
                                    out.println("Error: " + e.getMessage());
                                } finally {
                                    if (rs != null) try {
                                        rs.close();
                                    } catch (Exception ignored) {
                                    }
                                    if (pst != null) try {
                                        pst.close();
                                    } catch (Exception ignored) {
                                    }
                                    if (c1 != null) try {
                                        c1.close();
                                    } catch (Exception ignored) {
                                    }
                                }
                            %>

                        </table>
                    </td>
                </tr>

                <tr>
                    <td colspan="2"><%@include file="Bottom.jsp" %></td>
                </tr>
            </table>
        </form>
    </body>
</html>