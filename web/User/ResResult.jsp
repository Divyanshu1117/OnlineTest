<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Test Result</title>
        <style>
            table {
                border-collapse: collapse;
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
            .status-pass {
                color: green;
                font-weight: bold;
            }
            .status-fail {
                color: red;
                font-weight: bold;
            }
            .header-row {
                background-color: #996600;
                color: white;
            }
        </style>
    </head>
    <body>
        <%
            String qlf = "";
            try {
                String aaa = session.getAttribute("user").toString();
                out.println("Welcome : " + aaa);

                int tq = Integer.parseInt(session.getAttribute("count").toString()) - 1;
                int tqq = 10;

                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection c1 = DriverManager.getConnection("jdbc:mysql://localhost:3307/ProjectDb?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC", "root", "");

                PreparedStatement pst = c1.prepareStatement("SELECT * FROM PlaceResult WHERE SName=?");
                pst.setString(1, aaa);
                ResultSet rs = pst.executeQuery();
                if (!rs.next()) {
                    out.println("No results found for user.");
                    return;
                }
        %>

        <form name="f1" method="GET" action="Reasoning.jsp">
            <br><br>
            <table width="100%" align="center" border="2">
                <tr>
                    <td colspan="2"><%@ include file="Header.jsp" %></td>
                </tr>
                <tr>
                    <td style="width: 10%; vertical-align: top;"><%@ include file="Left.jsp" %></td>
                    <td style="width: 90%;">

                        <table width="100%" align="center" border="2">
                            <thead>
                                <tr class="header-row">
                                    <th colspan="2" class="center-align"><h1>RESULT</h1></th>
                                </tr>
                            </thead>
                            <tbody>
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
                                    <td class="right-align">Correct Answers</td>
                                    <td><%= rs.getString("CorrectAns")%></td>
                                </tr>
                                <%
                                    int correctAns = Integer.parseInt(rs.getString("CorrectAns"));
                                    int incorrectAns = tqq - correctAns;
                                %>
                                <tr>
                                    <td class="right-align">Incorrect Answers</td>
                                    <td><%= incorrectAns%></td>
                                </tr>
                                <%
                                    int halfQuestions = tqq / 2;
                                    if (correctAns > halfQuestions) {
                                        qlf = "Qualify";
                                    } else {
                                        qlf = "Not Qualify";
                                    }
                                %>
                                <tr>
                                    <td class="right-align">Status</td>
                                    <td class="<%= qlf.equals("Qualify") ? "status-pass" : "status-fail"%>"><%= qlf%></td>
                                </tr>
                            </tbody>
                        </table>

                        <%
                            Connection c2 = null;
                            PreparedStatement pst2 = null;
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                c2 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC", "root", "");

                                pst2 = c2.prepareStatement("INSERT INTO PlaceResult1 (SName, CorrectAns, IncorrectAns, ResultStatus) VALUES (?, ?, ?, ?)");
                                pst2.setString(1, aaa);
                                pst2.setInt(2, correctAns);
                                pst2.setInt(3, incorrectAns);
                                pst2.setString(4, qlf);
                                pst2.executeUpdate();

                            } catch (Exception ex) {
                                out.println("Error saving result: " + ex.getMessage());
                            } finally {
                                if (pst2 != null) {
                                    pst2.close();
                                }
                                if (c2 != null) {
                                    c2.close();
                                }
                            }
                        %>

                        <br>

                        <table>
                            <tr>
                                <td>
                                    <% if ("Qualify".equals(qlf)) { %>
                                    <h3><a href="Next1.jsp">Next Round</a></h3>
                                    <% } else { %>
                                    <h3><a href="../LoginForm.jsp">Sorry, You can't go for Next Round. Go Back.</a></h3>
                                    <% } %>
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
                rs.close();
                pst.close();
                c1.close();
            } catch (Exception e) {
                out.println("Error is: " + e.getMessage());
            }
        %>
    </body>
</html>