<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Student Details</title>
        <style>
            body {
                font-family: Arial, sans-serif;
            }
            .header-row {
                background-color: #666633;
                color: white;
                font-weight: bold;
                font-size: 14pt;
            }
            table {
                width: 70%;
                margin: 20px auto;
                border-collapse: collapse;
                border: 2px solid #000;
            }
            th, td {
                border: 1px solid #666;
                padding: 8px 12px;
                text-align: center;
            }
            a {
                color: blue;
                text-decoration: none;
                font-weight: bold;
            }
            a:hover {
                text-decoration: underline;
            }
            .not-applicable {
                color: blue;
                font-weight: bold;
            }
        </style>
    </head>
    <body>

        <form name="f1" method="post">
            <table>
                <thead>
                    <tr class="header-row">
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
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver").newInstance();
                            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb", "root", "");
                            PreparedStatement pst = conn.prepareStatement("SELECT * FROM stutb WHERE UserName = ?");
                            String username = (String) session.getAttribute("type");
                            pst.setString(1, username);
                            ResultSet rs = pst.executeQuery();

                            while (rs.next()) {
                                int percentage = Integer.parseInt(rs.getString("Percentage"));
                                String resultStatus = rs.getString("ResultStatus");
                    %>
                    <tr>
                        <td><%= rs.getString("RegID")%></td>
                        <td><%= rs.getString("FirstName")%></td>
                        <td><%= rs.getString("Class")%></td>
                        <td><%= rs.getString("Stream")%></td>
                        <td><%= rs.getString("Semester")%></td>
                        <td><%= rs.getString("Percentage")%></td>
                        <td><%= resultStatus%></td>
                        <td>
                            <%
                                if (percentage >= 60 && "All Clear".equals(resultStatus)) {
                            %>
                            <a href="PlaceTest.jsp?id=1&amp;id1=<%= rs.getString("FirstName")%>">Aptitude Test</a>
                            <%
                            } else {
                            %>
                            <span class="not-applicable">Not Applicable for Test</span>
                            <%
                                }
                            %>
                        </td>
                    </tr>
                    <%
                        }
                        rs.close();
                        pst.close();
                        conn.close();
                    } catch (Exception e) {
                    %>
                    <tr>
                        <td colspan="8" style="color: red; text-align:center;">
                            Error: <%= e.getMessage()%>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </form>

    </body>
</html>