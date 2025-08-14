<%@page pageEncoding="UTF-8"%>
<%@page import="java.sql.*, java.text.SimpleDateFormat, java.util.Date" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Feedback Form</title>
        <script>
            function Check() {
                if (document.FeedForm.t1.value.trim() === "") {
                    alert("Please enter First Name");
                    return false;
                }
                if (document.FeedForm.t2.value.trim() === "") {
                    alert("Please enter Last Name");
                    return false;
                }
                if (document.FeedForm.t3.value.trim() === "") {
                    alert("Please enter Email");
                    return false;
                }
                var email = document.FeedForm.t3.value;
                var hasAt = email.indexOf("@");
                var hasDot = email.lastIndexOf(".");
                if (hasAt < 1 || hasDot < hasAt + 2 || hasDot + 2 >= email.length) {
                    alert("Please enter a valid email address");
                    return false;
                }
                if (document.FeedForm.t4.value.trim() === "") {
                    alert("Please enter Contact No.");
                    return false;
                }
                var contact = document.FeedForm.t4.value.trim();
                if (contact.length !== 10 || !/^\d{10}$/.test(contact)) {
                    alert("The Contact No. should be exactly 10 digits.");
                    return false;
                }
                if (document.FeedForm.t5.value.trim() === "") {
                    alert("Please enter Your Feedback");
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
                <td width="20%"><%@include file="Left.jsp" %></td>
                <td width="80%" valign="top" bgcolor="">
                    <form name="FeedForm" method="post" action="FeedbackForm.jsp" onsubmit="return Check();">
                        <table width="100%" align="center" border="0">
                            <tr bgcolor="#999966">
                                <td align="center" colspan="3"><h1><b><u>FEEDBACK FORM</u></b></h1></td>
                            </tr>
                            <tr><td colspan="3">&nbsp;</td></tr>
                            <tr>
                                <td align="right">First Name</td>
                                <td><input type="text" name="t1"></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="right">Last Name</td>
                                <td><input type="text" name="t2"></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="right">Email</td>
                                <td><input type="text" name="t3"></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="right">Contact No.</td>
                                <td><input type="text" name="t4"></td>
                                <td>**Please enter personal no. only..**</td>
                            </tr>
                            <tr>
                                <td align="right">Comment</td>
                                <td><textarea rows="5" cols="30" name="t5"></textarea></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="center">&nbsp;</td>
                                <td><input type="submit" name="bt1" value="Save"></td>
                                <td>&nbsp;</td>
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
            if ("Save".equalsIgnoreCase(request.getParameter("bt1"))) {
                String a = request.getParameter("t1");
                String b = request.getParameter("t2");
                String c = request.getParameter("t3");
                String d = request.getParameter("t4");
                String f = request.getParameter("t5");

                String dt = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date());

                Connection c1 = null;
                PreparedStatement pst = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    c1 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb?useSSL=false&serverTimezone=UTC", "root", "");
                    pst = c1.prepareStatement("INSERT INTO feedbacktb (FirstName, LastName, Email, ContactNo, Comment, FDate) VALUES (?, ?, ?, ?, ?, ?)");
                    pst.setString(1, a);
                    pst.setString(2, b);
                    pst.setString(3, c);
                    pst.setString(4, d);
                    pst.setString(5, f);
                    pst.setString(6, dt);
                    pst.executeUpdate();
        %>
        <script>alert("Feedback Saved Successfully");</script>
        <%
                } catch (Exception e) {
                    e.printStackTrace();
                    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
                } finally {
                    if (pst != null) try {
                        pst.close();
                    } catch (Exception ex) {
                    }
                    if (c1 != null) try {
                        c1.close();
                    } catch (Exception ex) {
                    }
                }
            }
        %>
    </body>
</html>