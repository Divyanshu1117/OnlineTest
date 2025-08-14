<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%!
    public String htmlEscape(String s) {
        if (s == null) {
            return "";
        }
        return s.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>

<%
    String heading = request.getParameter("heading");
    String category = request.getParameter("category");

    String dbURL = "jdbc:mysql://localhost:3307/projectdb?useSSL=false&serverTimezone=UTC";
    String dbUser = "root";
    String dbPass = "";

    java.util.List<String> allowedCategories = java.util.Arrays.asList("apptb", "restb", "nettb", "techtb");

    if (category == null || !allowedCategories.contains(category)) {
%>
<p style="color:red; text-align:center; font-weight:bold;">Invalid category specified.</p>
<%
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title><%= htmlEscape(heading != null ? heading : "Unknown")%> Quiz Category</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f0f0e6;
            }
            table {
                border-collapse: collapse;
                margin: auto;
                width: 70%;
                background-color: #fff;
            }
            th, td {
                border: 1px solid #666;
                padding: 10px;
            }
            .heading {
                background-color: #666633;
                text-align: center;
            }
            .heading h2 {
                color: white;
                font-style: italic;
                font-weight: bold;
                text-decoration: underline;
                margin: 0;
            }
            .actions {
                text-align: center;
            }
            .actions a {
                color: #007BFF;
                text-decoration: none;
                font-weight: bold;
            }
            .actions a:hover {
                text-decoration: underline;
            }
            .error {
                color: red;
                text-align: center;
                font-weight: bold;
            }
        </style>
    </head>
    <body>

        <table>
            <tr class="heading">
                <td colspan="2">
                    <h2><%= htmlEscape(heading != null ? heading : "Unknown")%></h2>
                </td>
            </tr>

            <tr>
                <th>Question</th>
                <th class="actions">Actions</th>
            </tr>

            <%
                Connection conn = null;
                PreparedStatement ps = null;
                ResultSet rs = null;
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

                    String sql = "SELECT Qid, QuesName FROM " + category;
                    ps = conn.prepareStatement(sql);
                    rs = ps.executeQuery();

                    boolean hasData = false;
                    while (rs.next()) {
                        hasData = true;
            %>
            <tr>
                <td><%= htmlEscape(rs.getString("QuesName"))%></td>
                <td class="actions">
                    <a href="Edit3.jsp?id=<%= rs.getInt("Qid")%>&amp;category=<%= htmlEscape(category)%>">Edit</a> |
                    <a href="Delete.jsp?id=<%= rs.getInt("Qid")%>&amp;category=<%= htmlEscape(category)%>"
                       onclick="return confirm('Are you sure you want to delete this question?')">Delete</a>
                </td>
            </tr>
            <%
                }
                if (!hasData) {
            %>
            <tr>
                <td colspan="2" class="error">No questions found for this category.</td>
            </tr>
            <%
                }
            } catch (Exception e) {
            %>
            <tr>
                <td colspan="2" class="error">Error: <%= htmlEscape(e.getMessage())%></td>
            </tr>
            <%
                } finally {
                    if (rs != null) try {
                        rs.close();
                    } catch (Exception ignore) {
                    }
                    if (ps != null) try {
                        ps.close();
                    } catch (Exception ignore) {
                    }
                    if (conn != null) try {
                        conn.close();
                    } catch (Exception ignore) {
                    }
                }
            %>

        </table>

    </body>
</html>