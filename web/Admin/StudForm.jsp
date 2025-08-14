<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Student Registration Form</title>

        <script>
            function check() {
                if (document.StuFrm.t1.value === "") {
                    alert("Require First Name");
                    return false;
                }

                var reInt = /^[0-9_|\'|]*$/;
                if (reInt.test(document.StuFrm.t1.value)) {
                    alert("Only Alphabets in First Name");
                    return false;
                }

                if (document.StuFrm.t2.value === "") {
                    alert("Require Last Name");
                    return false;
                }

                if (reInt.test(document.StuFrm.t2.value)) {
                    alert("Only Alphabets in Last Name");
                    return false;
                }

                if (!document.StuFrm.r1.value) {
                    alert("Please select the gender");
                    return false;
                }

                if (document.StuFrm.t3.value === "") {
                    alert("Enter your Roll No.");
                    return false;
                }

                var reIntRoll = /^[a-zA-Z_|\'|]*$/;
                if (reIntRoll.test(document.StuFrm.t3.value)) {
                    alert("Only Numeric Allowed in Roll No.");
                    return false;
                }

                if (document.StuFrm.t4.value === "") {
                    alert("Enter your Father's Name");
                    return false;
                }

                if (reInt.test(document.StuFrm.t4.value)) {
                    alert("Only Alphabets in Father Name");
                    return false;
                }

                if (document.StuFrm.t5.value === "") {
                    alert("Enter Address");
                    return false;
                }

                if (document.StuFrm.t6.value === "") {
                    alert("Enter Contact No.");
                    return false;
                }

                var reIntContact = /^[a-zA-Z_|\'|]*$/;
                if (reIntContact.test(document.StuFrm.t6.value)) {
                    alert("Only Numeric Allowed in Mobile Number");
                    return false;
                }

                var mn = document.StuFrm.t6.value;
                if (mn.length !== 10) {
                    alert("Mobile Number must be 10 digits long...");
                    return false;
                }

                if (document.StuFrm.s1.value === "...SELECT...") {
                    alert("Please Select the Class");
                    return false;
                }

                if (document.StuFrm.s2.value === "...SELECT...") {
                    alert("Please select Stream");
                    return false;
                }

                if (document.StuFrm.t7.value === "") {
                    alert("Enter your Semester");
                    return false;
                }

                if (document.StuFrm.t8.value === "") {
                    alert("Enter your Session");
                    return false;
                }

                if (document.StuFrm.s3.value === "...SELECT...") {
                    alert("Please select your Result Status");
                    return false;
                }

                if (document.StuFrm.t9.value === "") {
                    alert("Enter your Percentage");
                    return false;
                }

                if (document.StuFrm.t10.value === "") {
                    alert("Please enter User Name");
                    return false;
                }

                var hasAt = document.StuFrm.t10.value.indexOf("@");
                var hasDot = document.StuFrm.t10.value.indexOf(".");
                if (hasAt === -1 || hasDot === -1) {
                    alert("Please enter valid/complete Email Id");
                    return false;
                }

                if (document.StuFrm.t11.value === "") {
                    alert("Please enter Password");
                    return false;
                }

                var a = document.StuFrm.t11.value;
                var b = a.length;
                if (b < 8) {
                    alert("The password should be greater than 8 characters");
                    return false;
                }

                return true;
            }
        </script>
    </head>
    <body>

        <table width="100%" align="center" border="2">
            <tr>
                <td colspan="2"><%@ include file="Header.jsp" %></td>
            </tr>
            <tr>
                <td width="10%"><%@ include file="Left.jsp" %></td>
                <td width="90%" align="center" valign="top">
                    <form name="StuFrm" method="post" action="StudForm.jsp" onsubmit="return check();">
                        <table width="100%" align="center" border="0" style="background-image: url('Images/bub1.jpg'); background-size: cover;">
                            <tr bgcolor="#333333">
                                <td align="center" colspan="3" style="color: white;">
                                    <h2><u><i>Student Registration Form</i></u></h2>
                                </td>
                            </tr>

                            <tr>
                                <td align="center">First Name</td>
                                <td><input type="text" name="t1" /></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="center">Last Name</td>
                                <td><input type="text" name="t2" /></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="center">Gender</td>
                                <td>
                                    <input type="radio" name="r1" value="Male" /> Male
                                    <input type="radio" name="r1" value="Female" /> Female
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="center">Roll No.</td>
                                <td><input type="text" name="t3" /></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="center">Father's Name</td>
                                <td><input type="text" name="t4" /></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="center">Permanent Address</td>
                                <td><textarea rows="3" cols="30" name="t5"></textarea></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="center">Contact No.</td>
                                <td><input type="text" name="t6" /></td>
                                <td>**It must be a Personal No.**</td>
                            </tr>
                            <tr>
                                <td align="center">Class</td>
                                <td>
                                    <select name="s1">
                                        <option>...SELECT...</option>
                                        <option value="MCA">MCA</option>
                                        <option value="M.SC">M.SC</option>
                                    </select>
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="center">Stream</td>
                                <td>
                                    <select name="s2">
                                        <option>...SELECT...</option>
                                        <option value="CS">Computer Application</option>
                                        <option value="CA">Computer Science</option>
                                    </select>
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="center">Semester</td>
                                <td><input type="text" name="t7" /></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="center">Session</td>
                                <td><input type="text" name="t8" /></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="center">Result Status</td>
                                <td>
                                    <select name="s3">
                                        <option>...SELECT...</option>
                                        <option value="All Clear">All Clear</option>
                                        <option value="BackLogs">BackLogs</option>
                                    </select>
                                </td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td align="center">Percentage</td>
                                <td><input type="text" name="t9" /></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr bgcolor="#CCCCCC">
                                <td align="center" style="color:red;">User Name</td>
                                <td><input type="text" name="t10" /></td>
                                <td style="color:red;">** It should be an email id **</td>
                            </tr>
                            <tr bgcolor="#CCCCCC">
                                <td align="center" style="color:red;">Password</td>
                                <td><input type="password" name="t11" /></td>
                                <td style="color:red;">** It should not be less than 8 Characters **</td>
                            </tr>

                            <tr>
                                <td align="center">&nbsp;</td>
                                <td><input type="submit" name="bt1" value="Save" /></td>
                                <td>&nbsp;</td>
                            </tr>
                        </table>
                    </form>
                </td>
            </tr>
            <tr>
                <td colspan="2"><%@ include file="Bottom.jsp" %></td>
            </tr>
        </table>

        <%
            if ("POST".equalsIgnoreCase(request.getMethod())) {
                String a = request.getParameter("t1");
                String b = request.getParameter("t2");
                String c = request.getParameter("r1");
                String d = request.getParameter("t3");
                String e = request.getParameter("t4");
                String f = request.getParameter("t5");
                String g = request.getParameter("t6");
                String h = request.getParameter("s1");
                String i = request.getParameter("s2");
                String j = request.getParameter("t7");
                String k = request.getParameter("t8");
                String l = request.getParameter("s3");
                String m = request.getParameter("t9");
                String n = request.getParameter("t10");
                String o = request.getParameter("t11");

                Connection c1 = null;
                PreparedStatement pst = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    c1 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC", "root", "");
                    String sql = "INSERT INTO stutb (FirstName, LastName, Gender, RollNo, FatherName, Address, ContactNo, Class, Stream, Semester, Session, ResultStatus, Percentage, UserName, Password) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
                    pst = c1.prepareStatement(sql);
                    pst.setString(1, a);
                    pst.setString(2, b);
                    pst.setString(3, c);
                    pst.setString(4, d);
                    pst.setString(5, e);
                    pst.setString(6, f);
                    pst.setString(7, g);
                    pst.setString(8, h);
                    pst.setString(9, i);
                    pst.setString(10, j);
                    pst.setString(11, k);
                    pst.setString(12, l);
                    pst.setString(13, m);
                    pst.setString(14, n);
                    pst.setString(15, o);

                    int rows = pst.executeUpdate();
                    if (rows > 0) {
        %>
        <script>alert('Record saved successfully');</script>
        <%
                    }
                } catch (Exception ex) {
                    out.println("Error: " + ex.getMessage());
                } finally {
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
            }
        %>

    </body>
</html>