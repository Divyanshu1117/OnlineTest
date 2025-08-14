<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Student Detail</title>
        <style>
            body {
                font-family: Arial, sans-serif;
            }
            .header-bar {
                background-color: #666633;
                color: white;
                text-align: center;
                font-weight: bold;
                font-size: 18px;
                padding: 10px 0;
            }
            table {
                border-collapse: collapse;
                width: 60%;
                margin: 0 auto;
            }
            th, td {
                border: 2px solid #000;
                padding: 8px 12px;
                text-align: center;
            }
            th {
                background-color: #ccc;
            }
            a {
                text-decoration: none;
                color: #0066cc;
            }
            a:hover {
                text-decoration: underline;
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
                    <td width="80%" align="center">
                        <div class="header-bar">Student Detail</div>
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
                                    <th>Tests</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    try {
                                        Connection c1;
                                        PreparedStatement pst;
                                        ResultSet rs = null;
                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        c1 = DriverManager.getConnection(
                                                "jdbc:mysql://localhost:3307/projectdb?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC",
                                                "root", "");
                                        pst = c1.prepareStatement("select * from stutb where UserName=?");
                                        String aaa = (String) session.getAttribute("type");
                                        pst.setString(1, aaa);
                                        rs = pst.executeQuery();

                                        while (rs.next()) {
                                %>
                                <tr>
                                    <td><%= rs.getString("RollNo")%></td>
                                    <td><%= rs.getString("FirstName")%></td>
                                    <td><%= rs.getString("Class")%></td>
                                    <td><%= rs.getString("Stream")%></td>
                                    <td><%= rs.getString("Semester")%></td>
                                    <td><%= rs.getString("Percentage")%></td>
                                    <td><%= rs.getString("ResultStatus")%></td>
                                    <td>
                                        <%
                                            int p = Integer.parseInt(rs.getString("Percentage"));
                                            if (p >= 60 && "All Clear".equals(rs.getString("ResultStatus"))) {
                                        %>
                                        <a href="Networking.jsp?id=1&amp;id1=<%= rs.getString("FirstName")%>">Networking Test</a> / 
                                        <a href="Technical.jsp?id=4&amp;id4=<%= rs.getString("FirstName")%>">Technical Test</a>
                                        <%
                                        } else {
                                        %>
                                        &nbsp;
                                        <%
                                            }
                                        %>
                                    </td>
                                </tr>
                                <%
                                        }
                                        rs.close();
                                        pst.close();
                                        c1.close();
                                    } catch (Exception e) {
                                        out.println("Error: " + e.getMessage());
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