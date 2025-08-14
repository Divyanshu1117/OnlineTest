<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Student Details</title>
        <style>
            table {
                border-collapse: collapse;
                margin: auto;
                width: 60%;
            }
            table, th, td {
                border: 2px solid black;
            }
            th, td {
                padding: 8px 12px;
                text-align: center;
            }
            p.header {
                background-color: #666633;
                color: white;
                font-weight: bold;
                font-size: 14pt;
                text-align: center;
                padding: 8px 0;
            }
        </style>
    </head>
    <body>
        <form name="f1">
            <table width="100%" align="center" border="2">
                <tr>
                    <td colspan="2"><%@ include file="Header.jsp" %></td>
                </tr>

                <tr>
                    <td width="20%"><%@ include file="Left.jsp" %></td>
                    <td width="80%" style="text-align:center;">
                        <p class="header">Student Detail</p>

                        <table>
                            <thead>
                                <tr>
                                    <th>Roll No</th>
                                    <th>First Name</th>
                                    <th>Class</th>
                                    <th>Stream</th>
                                    <th>Semester</th>
                                    <th>Percentage</th>
                                    <th>Status</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    Connection c1 = null;
                                    PreparedStatement pst = null;
                                    ResultSet rs = null;
                                    try {
                                        Class.forName("com.mysql.cj.jdbc.Driver").newInstance();
                                        c1 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb", "root", "");

                                        String userType = (String) session.getAttribute("type");
                                        pst = c1.prepareStatement("SELECT * FROM stutb WHERE UserName=?");
                                        pst.setString(1, userType);
                                        rs = pst.executeQuery();

                                        while (rs.next()) {
                                            String rollNo = rs.getString("RollNo");
                                            String firstName = rs.getString("FirstName");
                                            String className = rs.getString("Class");
                                            String stream = rs.getString("Stream");
                                            String semester = rs.getString("Semester");
                                            String percentageStr = rs.getString("Percentage");
                                            String resultStatus = rs.getString("ResultStatus");
                                            int percentage = Integer.parseInt(percentageStr);
                                %>
                                <tr>
                                    <td><%= rollNo%></td>
                                    <td><%= firstName%></td>
                                    <td><%= className%></td>
                                    <td><%= stream%></td>
                                    <td><%= semester%></td>
                                    <td><%= percentageStr%></td>
                                    <td><%= resultStatus%></td>
                                    <td>
                                        <% if (percentage >= 60 && "All Clear".equals(resultStatus)) {%>
                                        <a href="Reasoning.jsp?id=1&amp;id1=<%= firstName%>">Reasoning Test</a>
                                        <% } %>
                                    </td>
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
                                        } catch (Exception e) {
                                        }
                                        try {
                                            if (pst != null) {
                                                pst.close();
                                            }
                                        } catch (Exception e) {
                                        }
                                        try {
                                            if (c1 != null) {
                                                c1.close();
                                            }
                                        } catch (Exception e) {
                                        }
                                    }
                                %>
                            </tbody>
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