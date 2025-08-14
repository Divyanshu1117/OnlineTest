<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>View Student Information</title>
    </head>
    <body style="background-image: url('Images/bub1.jpg'); background-size: cover;">

        <table width="100%" align="center" border="2">
            <tr>
                <td colspan="2"><%@ include file="Header.jsp" %></td>
            </tr>

            <tr>
                <td width="10%"><%@ include file="Left.jsp" %></td>
                <td width="90%" valign="top">

                    <form method="post" action="Viewstu.jsp">
                        <table width="100%" align="center" border="1" style="background-color: rgba(255,255,255,0.8);">
                            <tr bgcolor="#333333">
                                <td align="center" colspan="14" style="color: white;">
                                    <h2><i><u>View Student Information Form</u></i></h2>
                                </td>
                            </tr>

                            <tr><td colspan="14">&nbsp;</td></tr>

                            <tr>
                                <td align="center">Reg ID</td>
                                <td align="center">First Name</td>
                                <td align="center">Last Name</td>
                                <td align="center">Gender</td>
                                <td align="center">Father's Name</td>
                                <td align="center">Permanent Address</td>
                                <td align="center">Contact No.</td>
                                <td align="center">Class</td>
                                <td align="center">Stream</td>
                                <td align="center">Semester</td>
                                <td align="center">Session</td>
                                <td align="center">Result Status</td>
                                <td align="center">Percentage</td>
                                <td align="center">Username</td>
                            </tr>

                            <%
                                Connection c1 = null;
                                PreparedStatement pst = null;
                                ResultSet rs = null;
                                try {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    c1 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC", "root", "");
                                    pst = c1.prepareStatement("SELECT * FROM stutb");
                                    rs = pst.executeQuery();

                                    while (rs.next()) {
                                        String gender = rs.getString("Gender");
                                        if ("1".equals(gender) || "Male".equalsIgnoreCase(gender)) {
                                            gender = "Male";
                                        } else if ("2".equals(gender) || "Female".equalsIgnoreCase(gender)) {
                                            gender = "Female";
                                        }
                            %>
                            <tr>
                                <td align="center"><%= rs.getInt("RegID")%></td>
                                <td align="center"><%= rs.getString("FirstName")%></td>
                                <td align="center"><%= rs.getString("LastName")%></td>
                                <td align="center"><%= gender%></td>
                                <td align="center"><%= rs.getString("FatherName")%></td>
                                <td align="center"><%= rs.getString("Address")%></td>
                                <td align="center"><%= rs.getString("ContactNo")%></td>
                                <td align="center"><%= rs.getString("Class")%></td>
                                <td align="center"><%= rs.getString("Stream")%></td>
                                <td align="center"><%= rs.getString("Semester")%></td>
                                <td align="center"><%= rs.getString("Session")%></td>
                                <td align="center"><%= rs.getString("ResultStatus")%></td>
                                <td align="center"><%= rs.getInt("Percentage")%></td>
                                <td align="center"><%= rs.getString("UserName")%></td>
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