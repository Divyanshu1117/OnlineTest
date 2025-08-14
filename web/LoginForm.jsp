<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@page import="java.sql.*" %>

<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Login Page</title>

        <script>
            function Check() {
                if (document.FeedForm.t1.value.trim() === "") {
                    alert("Please enter User Name");
                    return false;
                }
                if (document.FeedForm.t2.value.trim() === "") {
                    alert("Enter Password");
                    return false;
                }
                return true;
            }
        </script>
    </head>
    <body>
        <form name="FeedForm" method="post" action="LoginForm.jsp" onsubmit="return Check();">
            <table width="100%" align="center" border="2">
                <tr>
                    <td colspan="2"><%@ include file="Header.jsp" %></td>
                </tr>

                <tr>
                    <td width="20%"><%@ include file="Left.jsp" %></td>
                    <td width="80%" valign="top">
                        <table width="100%" align="center" border="0">
                            <tr bgcolor="#999966">
                                <td align="center" colspan="3">
                                    <h1><b><u>LOGIN FORM</u></b></h1>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="center" colspan="3">
                                    <input type="radio" name="r1" value="Admin" required>ADMIN
                                    <input type="radio" name="r1" value="User" required>USER
                                    <!-- <input type="radio" name="r1" value="Result">RESULT -->
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="right">User Name</td>
                                <td><input type="text" name="t1" /></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="right">Password</td>
                                <td><input type="password" name="t2" /></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td colspan="3">&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="right">&nbsp;</td>
                                <td><input type="checkbox" name="ck1" value="Remember Me" />Remember Me</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td></td>
                                <td><input type="submit" name="bt1" value="Submit" /></td>
                                <td>&nbsp;</td>
                            </tr>
                        </table>
                    </td>
                </tr>

                <tr>
                    <td colspan="2"><%@ include file="Bottom.jsp" %></td>
                </tr>
            </table>

        </form>

        <%
            Connection c1;
            PreparedStatement pst;
            ResultSet rs;
            try {
                if ("POST".equalsIgnoreCase(request.getMethod())) {
                    String userType = request.getParameter("r1");
                    if (userType != null) {
                        if ("Admin".equalsIgnoreCase(userType)) {
                            String username = request.getParameter("t1").trim();
                            String password = request.getParameter("t2").trim();

                            Class.forName("com.mysql.cj.jdbc.Driver");
                            c1 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb?useSSL=false&serverTimezone=UTC", "root", "");

                            pst = c1.prepareStatement("SELECT * FROM admintb WHERE LOWER(UserName) = LOWER(?) AND Password=?");
                            pst.setString(1, username);
                            pst.setString(2, password);

                            rs = pst.executeQuery();

                            if (rs.next()) {
                                session.setAttribute("user", username);
                                response.sendRedirect("Admin/MainAdmin.jsp");
                            } else {
        %>
        <script>alert("Invalid Username/Password");</script>
        <%
            }
        } else if ("User".equalsIgnoreCase(userType)) {
            String username = request.getParameter("t1").trim();
            String password = request.getParameter("t2").trim();

            Class.forName("com.mysql.cj.jdbc.Driver");
            c1 = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3307/projectdb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                    "root",
                    ""
            );

            pst = c1.prepareStatement("SELECT * FROM stutb WHERE UserName=? AND Password=?");
            pst.setString(1, username);
            pst.setString(2, password);
            rs = pst.executeQuery();

            if (rs.next()) {
                session.setAttribute("user", username);
                response.sendRedirect("User/MainUser.jsp");
            } else {
        %>
        <script>alert("Invalid Username/Password");</script>
        <%
                            }
                        }
                        /*
                        else if ("Result".equalsIgnoreCase(userType)) {
                            String username = request.getParameter("t1").trim();
                            session.setAttribute("user5", username);
                            response.sendRedirect("Viewmail.jsp");
                        }
                         */
                    }
                }
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            }
        %>
    </body>
</html>