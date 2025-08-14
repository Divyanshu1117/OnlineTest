<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Technical Test</title>
        <style>
            table {
                border-collapse: collapse;
                width: 100%;
            }
            table, td {
                border: 1px solid #000;
            }
            td {
                padding: 6px;
                vertical-align: top;
            }
            .right-align {
                text-align: right;
            }
            .center-align {
                text-align: center;
            }
            textarea, input[type=text] {
                width: 100%;
                box-sizing: border-box;
            }
        </style>
        <script>
            let totalSeconds = 15 * 60;

            function pad(n) {
                return n < 10 ? '0' + n : n;
            }

            function updateTimer() {
                let mins = Math.floor(totalSeconds / 60);
                let secs = totalSeconds % 60;
                document.f1.txt3.value = pad(mins) + ":" + pad(secs);

                if (totalSeconds <= 0) {
                    clearInterval(timerInterval);
                    alert("Time is up! The test will be submitted automatically.");
                    document.f1.submit();
                } else {
                    totalSeconds--;
                }
            }

            let timerInterval;

            function startTimer() {
                updateTimer();
                timerInterval = setInterval(updateTimer, 1000);
            }
        </script>

    </head>
    <body onload="startTimer();">


        <%
            Connection c1 = null;
            PreparedStatement pst = null;
            ResultSet rs = null;

            try {
                String aa = request.getParameter("id");

                Class.forName("com.mysql.cj.jdbc.Driver");
                c1 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC", "root", "");

                if (aa == null) {
                    String aaa = (String) session.getAttribute("user");
                    out.println("Welcome : " + aaa);

                    int pp = Integer.parseInt(session.getAttribute("count2").toString());
                    pp++;
                    session.setAttribute("count2", pp);

                    if (pp > 10) {
                        response.sendRedirect("TechResult.jsp");
                        return;
                    }

                    String rr = request.getParameter("r1");
                    String uans = "D";

                    if ("A".equals(rr)) {
                        uans = "A";
                    } else if ("B".equals(rr)) {
                        uans = "B";
                    } else if ("C".equals(rr)) {
                        uans = "C";
                    }

                    pst = c1.prepareStatement("SELECT * FROM PlaceResult WHERE SName = ?");
                    pst.setString(1, aaa);
                    rs = pst.executeQuery();

                    if (rs.next()) {
                        int cv = rs.getInt("CorrectAns");
                        int iv = rs.getInt("IncorrectAns");

                        String qqq = (String) session.getAttribute("qq");
                        if (qqq.equals(uans)) {
                            cv++;
                        } else {
                            iv++;
                        }

                        pst = c1.prepareStatement("UPDATE PlaceResult SET CorrectAns=?, IncorrectAns=? WHERE SName=?");
                        pst.setInt(1, cv);
                        pst.setInt(2, iv);
                        pst.setString(3, aaa);
                        pst.executeUpdate();

                        pst = c1.prepareStatement("SELECT * FROM techtb WHERE Qid = ?");
                        pst.setInt(1, pp);
                        rs = pst.executeQuery();
                        if (!rs.next()) {
                            out.println("No more questions available.");
                            return;
                        }
                    } else {
                        out.println("User not found in results.");
                        return;
                    }
                } else {
                    String aaa = request.getParameter("id4");
                    out.println("Welcome : " + aaa);

                    session.setAttribute("user", aaa);
                    session.setAttribute("count2", 1);

                    pst = c1.prepareStatement("DELETE FROM PlaceResult WHERE SName = ?");
                    pst.setString(1, aaa);
                    pst.executeUpdate();

                    pst = c1.prepareStatement("INSERT INTO PlaceResult(SName, CorrectAns, IncorrectAns) VALUES (?, 0, 0)");
                    pst.setString(1, aaa);
                    pst.executeUpdate();

                    pst = c1.prepareStatement("SELECT * FROM techtb WHERE Qid = 1");
                    rs = pst.executeQuery();
                    if (!rs.next()) {
                        out.println("No questions found.");
                        return;
                    }
                }
        %>

        <form name="f1" method="GET" action="Technical.jsp">
            <table width="100%" border="2" style="margin:auto;">
                <tr>
                    <td colspan="2"><%@ include file="Header.jsp" %></td>
                </tr>
                <tr>
                    <td width="20%"><%@ include file="Left.jsp" %></td>
                    <td width="80%" class="center-align">
                        <table bgcolor="#CC99FF" width="100%" border="0" style="margin:auto;">
                            <tr>
                                <td colspan="2" class="center-align"><h3><b>TECHNICAL TEST</b></h3></td>
                            </tr>
                            <tr>
                                <td>Current Time <input type="text" name="txt3" readonly></td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td class="right-align" style="vertical-align:top;">Question Name</td>
                                <td><textarea rows="8" cols="35" name="ta" readonly><%= rs.getString("QuesName")%></textarea></td>
                            </tr>
                            <tr>
                                <td class="right-align">A</td>
                                <td><input type="text" name="t1" value="<%= rs.getString("Ans1")%>" readonly></td>
                            </tr>
                            <tr>
                                <td class="right-align">B</td>
                                <td><input type="text" name="t2" value="<%= rs.getString("Ans2")%>" readonly></td>
                            </tr>
                            <tr>
                                <td class="right-align">C</td>
                                <td><input type="text" name="t3" value="<%= rs.getString("Ans3")%>" readonly></td>
                            </tr>
                            <tr>
                                <td class="right-align">D</td>
                                <td><input type="text" name="t4" value="<%= rs.getString("Ans4")%>" readonly></td>
                            </tr>
                            <tr>
                                <td class="right-align">&nbsp;</td>
                                <td>
                                    <input type="radio" name="r1" value="A" required>A
                                    <input type="radio" name="r1" value="B">B
                                    <input type="radio" name="r1" value="C">C
                                    <input type="radio" name="r1" value="D">D
                                </td>
                            </tr>
                            <tr>
                                <td class="right-align">&nbsp;</td>
                                <td>
                                    <%
                                        session.setAttribute("qq", rs.getString("SelectAns"));
                                    %>
                                    <input type="submit" name="bt1" value="Next">
                                </td>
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

    </body>
</html>