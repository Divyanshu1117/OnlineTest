<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Test Result</title>
        <style>
            table {
                border-collapse: collapse;
                width: 100%;
            }
            table, th, td {
                border: 2px solid black;
            }
            td, th {
                padding: 8px;
            }
            .right-align {
                text-align: right;
            }
            .center-align {
                text-align: center;
            }
            .header-row {
                background-color: #996600;
                color: white;
            }
            .status-qualify {
                color: green;
                font-weight: bold;
            }
            .status-notqualify {
                color: red;
                font-weight: bold;
            }
        </style>
    </head>
    <body>
        <%
            try {
                String aaa = session.getAttribute("user").toString();
                out.println("Welcome : " + aaa);
                int tq = Integer.parseInt(session.getAttribute("count2").toString()) - 1;
                String qlf;
                int tqq = 10;

                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection c1 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC", "root", "");

                PreparedStatement pst = c1.prepareStatement("SELECT * FROM PlaceResult WHERE SName = ?");
                pst.setString(1, aaa);
                ResultSet rs = pst.executeQuery();
                if (!rs.next()) {
                    out.println("No results found for user.");
                    return;
                }
        %>

        <form name="f1" method="GET" action="Reasoning.jsp">
            <br><br>
            <table border="2" style="width:100%; margin:auto;">
                <tr>
                    <td colspan="2"><%@ include file="Header.jsp" %></td>
                </tr>
                <tr>
                    <td style="width: 10%; vertical-align: top;"><%@ include file="Left.jsp" %></td>
                    <td style="width: 90%;" class="center-align">
                        <table border="5" style="background-color: #996600; width: 100%;">
                            <tr class="header-row">
                                <th colspan="2" class="center-align"><h1>RESULT</h1></th>
                            </tr>

                            <tr>
                                <td class="right-align">Candidate Name</td>
                                <td><%= rs.getString("SName")%></td>
                            </tr>
                            <tr>
                                <td class="right-align">Total Questions</td>
                                <td><%= tqq%></td>
                            </tr>
                            <tr>
                                <td class="right-align">Attempted Questions</td>
                                <td><%= tq%></td>
                            </tr>
                            <tr>
                                <td class="right-align">Correct Ans</td>
                                <td><%= rs.getString("CorrectAns")%></td>
                            </tr>
                            <%
                                int inc = Integer.parseInt(rs.getString("CorrectAns"));
                                int inc1 = tqq - inc;
                            %>
                            <tr>
                                <td class="right-align">Incorrect Ans</td>
                                <td><%= inc1%></td>
                            </tr>
                            <%
                                int p2 = Integer.parseInt(rs.getString("CorrectAns"));
                                int p3 = Integer.parseInt(rs.getString("IncorrectAns"));

                                int tq1 = tqq / 2;
                                if (inc > tq1) {
                                    qlf = "Qualify";
                            %>
                            <tr>
                                <td class="right-align">Status</td>
                                <td class="status-qualify"><%= qlf%></td>
                            </tr>
                            <%
                            } else {
                                qlf = "Not Qualify";
                            %>
                            <tr>
                                <td class="right-align">Status</td>
                                <td class="status-notqualify"><%= qlf%></td>
                            </tr>
                            <%
                                }

                                try {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    Connection c2 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC", "root", "");

                                    PreparedStatement pst2 = c2.prepareStatement(
                                            "INSERT INTO PlaceResult1 (SName, CorrectAns, IncorrectAns, ResultStatus) VALUES (?, ?, ?, ?)"
                                    );
                                    pst2.setString(1, aaa);
                                    pst2.setInt(2, p2);
                                    pst2.setInt(3, p3);
                                    pst2.setString(4, qlf);
                                    pst2.executeUpdate();

                                    pst2.close();
                                    c2.close();
                                } catch (Exception ee) {
                                    out.println("Error inserting result: " + ee.getMessage());
                                }
                            %>
                            <tr><td colspan="2">&nbsp;</td></tr>
                            <%
                                if (qlf.equals("Qualify")) {
                            %>
                            <tr>
                                <td class="right-align">&nbsp;</td>
                                <td><h3>Thanks for giving the Test successfully... <a href="../Login.jsp">Exit Test</a></h3></td>
                            </tr>
                            <%
                            } else {
                            %>
                            <tr>
                                <td class="right-align">&nbsp;</td>
                                <td><h3>Thanks for giving the Test successfully... <a href="../LoginForm.jsp">Exit Test</a></h3></td>
                            </tr>
                            <%
                                }
                            %>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td colspan="2"><%@ include file="Bottom.jsp" %></td>
                </tr>
            </table>
        </form>

        <%
                rs.close();
                pst.close();
                c1.close();
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            }
        %>
    </body>
</html>