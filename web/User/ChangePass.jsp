<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<html>
    <head>
        <meta charset="UTF-8" />
        <title>Change Password</title>
        <script>
            function Check() {
                if (document.f1.t1.value === "") {
                    alert("Enter Password");
                    return false;
                }
                if (document.f1.t2.value === "") {
                    alert("Enter New Password");
                    return false;
                }
                if (document.f1.t3.value === "") {
                    alert("Enter Confirm Password");
                    return false;
                }
                if (document.f1.t2.value !== document.f1.t3.value) {
                    alert("Please Confirm your Password");
                    return false;
                }
                return true;
            }
        </script>
    </head>
    <body>
        <table width="100%" align="center" border="2">
            <tr>
                <td colspan="2"><%@include file="Header.jsp" %></td>
            </tr>
            <tr>
                <td width="10%"><%@include file="Left.jsp" %></td>
                <td width="90%" align="center">
                    <form name="f1" method="post" action="ChangePass.jsp" onsubmit="return Check();">
                        <table width="100%" align="center" border="0">
                            <tr bgcolor="#FFFF99">
                                <td align="center" colspan="2" style="color:red;"><h1><u>CHANGE YOUR PASSWORD</u></h1></td>
                            </tr>
                            <tr><td colspan="2">&nbsp;</td></tr>
                            <tr>
                                <td align="right">Password</td>
                                <td><input type="password" name="t1" /></td>
                            </tr>
                            <tr>
                                <td align="right">New Password</td>
                                <td><input type="password" name="t2" /></td>
                            </tr>
                            <tr>
                                <td align="right">Confirm Password</td>
                                <td><input type="password" name="t3" /></td>
                            </tr>
                            <tr><td colspan="2">&nbsp;</td></tr>
                            <tr>
                                <td align="right">&nbsp;</td>
                                <td><input type="submit" name="bt1" value="Reset" /></td>
                            </tr>
                        </table>
                    </form>
                </td>
            </tr>
            <tr>
                <td colspan="2"><%@include file="Bottom.jsp" %></td>
            </tr>
        </table>

        <%
            if ("POST".equalsIgnoreCase(request.getMethod())) {
                String oldPass = request.getParameter("t1");
                String newPass = request.getParameter("t2");
                String userName = (String) session.getAttribute("user");

                if (userName == null) {
                    out.println("<script>alert('Session expired, please login again');</script>");
                } else {
                    Connection c1 = null;
                    PreparedStatement pst = null;
                    ResultSet rs = null;
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver").newInstance();
                        c1 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb?useSSL=false&serverTimezone=UTC", "root", "");

                        pst = c1.prepareStatement("SELECT Password FROM stutb WHERE UserName=?");
                        pst.setString(1, userName);
                        rs = pst.executeQuery();
                        if (rs.next()) {
                            String currentPass = rs.getString("Password");
                            if (oldPass.equals(currentPass)) {
                                rs.close();
                                pst.close();

                                pst = c1.prepareStatement("UPDATE stutb SET Password=? WHERE UserName=?");
                                pst.setString(1, newPass);
                                pst.setString(2, userName);
                                int updated = pst.executeUpdate();

                                if (updated > 0) {
                                    out.println("<script>alert('Password Changed Successfully');</script>");
                                } else {
                                    out.println("<script>alert('Password change failed');</script>");
                                }
                            } else {
                                out.println("<script>alert('Old password is incorrect');</script>");
                            }
                        } else {
                            out.println("<script>alert('User not found');</script>");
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
                }
            }

        %>

    </body>
</html>