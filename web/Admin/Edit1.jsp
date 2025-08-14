<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>View Questions</title>
    </head>
    <body>
        <form method="post" action="Viewfeed.jsp">
            <table width="100%" align="center" border="1">

                <tr bgcolor="#666633">
                    <td align="center" colspan="7">
                        <h1><font color="white"><i>View Questions</i></font></h1>
                    </td>
                </tr>

                <tr><td colspan="7">&nbsp;</td></tr>

                <tr>
                    <td align="center">Question Name</td>
                    <td align="center">Ans1</td>
                    <td align="center">Ans2</td>
                    <td align="center">Ans3</td>
                    <td align="center">Ans4</td>
                    <td align="center">Select Answer</td>
                    <td align="center">Transaction</td>
                </tr>

                <%
                    String category = request.getParameter("s1");
                    session.setAttribute("type", category);

                    String tableName = "";
                    if ("Aptitude".equalsIgnoreCase(category)) {
                        tableName = "apptb";
                    } else if ("Reasoning".equalsIgnoreCase(category)) {
                        tableName = "restb";
                    } else if ("Networking".equalsIgnoreCase(category)) {
                        tableName = "nettb";
                    } else if ("Technical".equalsIgnoreCase(category)) {
                        tableName = "techtb";
                    }

                    if (!tableName.isEmpty()) {
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            try (Connection conn = DriverManager.getConnection(
                                    "jdbc:mysql://localhost:3307/projectdb?useSSL=false&serverTimezone=UTC",
                                    "root", ""); PreparedStatement pst = conn.prepareStatement("SELECT * FROM " + tableName); ResultSet rs = pst.executeQuery()) {

                                while (rs.next()) {
                %>
                <tr>
                    <td align="center"><%= rs.getString(2)%></td>
                    <td align="center"><%= rs.getString(3)%></td>
                    <td align="center"><%= rs.getString(4)%></td>
                    <td align="center"><%= rs.getString(5)%></td>
                    <td align="center"><%= rs.getString(6)%></td>
                    <td align="center"><%= rs.getString(7)%></td>
                    <td align="center">
                        <a href="Edit2.jsp?id=<%= rs.getString(1)%>&amp;category=<%= tableName%>&amp;heading=<%= category%>">Edit</a>
                        <a href="Delete.jsp?id=<%= rs.getString(1)%>&amp;category=<%= tableName%>">Delete</a>

                    </td>

                </tr>
                <%
                        }
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                %>
                <tr><td colspan="7" align="center" style="color:red;">Error loading questions: <%= e.getMessage()%></td></tr>
                <%
                    }
                } else {
                %>
                <tr><td colspan="7" align="center" style="color:red;">Invalid category selected.</td></tr>
                <%
                    }
                %>

            </table>
        </form>
    </body>
</html>