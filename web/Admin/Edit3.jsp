<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.sql.*, jakarta.servlet.*, jakarta.servlet.http.*" %>
<%
    String dbURL = "jdbc:mysql://localhost:3307/projectdb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    String dbUser = "root";
    String dbPass = "";

    String qid = request.getParameter("id");
    String category = request.getParameter("category");

    if (qid == null || category == null) {
        out.println("Missing question ID or category.");
        return;
    }

    String ques = request.getParameter("t1");
    String ans1 = request.getParameter("t2");
    String ans2 = request.getParameter("t3");
    String ans3 = request.getParameter("t4");
    String ans4 = request.getParameter("t5");
    String selectAns = request.getParameter("t6");
    String btn = request.getParameter("bt1");

    Connection conn = null;
    PreparedStatement pst = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

        if ("Update".equalsIgnoreCase(btn)) {

            String query = "";
            if ("apptb".equalsIgnoreCase(category)) {
                query = "UPDATE apptb SET QuesName=?, Ans1=?, Ans2=?, Ans3=?, Ans4=?, SelectAns=? WHERE Qid=?";
            } else if ("restb".equalsIgnoreCase(category)) {
                query = "UPDATE restb SET QuesName=?, Ans1=?, Ans2=?, Ans3=?, Ans4=?, SelectAns=? WHERE Qid=?";
            } else if ("nettb".equalsIgnoreCase(category)) {
                query = "UPDATE nettb SET QuesName=?, Ans1=?, Ans2=?, Ans3=?, Ans4=?, SelectAns=? WHERE Qid=?";
            } else if ("techtb".equalsIgnoreCase(category)) {
                query = "UPDATE techtb SET QuesName=?, Ans1=?, Ans2=?, Ans3=?, Ans4=?, SelectAns=? WHERE Qid=?";
            } else {
                out.println("Invalid category.");
                return;
            }

            pst = conn.prepareStatement(query);
            pst.setString(1, ques);
            pst.setString(2, ans1);
            pst.setString(3, ans2);
            pst.setString(4, ans3);
            pst.setString(5, ans4);
            pst.setString(6, selectAns);
            pst.setInt(7, Integer.parseInt(qid));

            int rowsUpdated = pst.executeUpdate();
            if (rowsUpdated > 0) {
                out.println("<script>alert('Record updated successfully!'); window.location='Edit2.jsp?category=" + category + "&heading=" + category + "';</script>");
            } else {
                out.println("Update failed.");
            }
        } else {
 
            String query = "";
            if ("apptb".equalsIgnoreCase(category)) {
                query = "SELECT * FROM apptb WHERE Qid=?";
            } else if ("restb".equalsIgnoreCase(category)) {
                query = "SELECT * FROM restb WHERE Qid=?";
            } else if ("nettb".equalsIgnoreCase(category)) {
                query = "SELECT * FROM nettb WHERE Qid=?";
            } else if ("techtb".equalsIgnoreCase(category)) {
                query = "SELECT * FROM techtb WHERE Qid=?";
            } else {
                out.println("Invalid category.");
                return;
            }

            pst = conn.prepareStatement(query);
            pst.setInt(1, Integer.parseInt(qid));
            rs = pst.executeQuery();

            if (rs.next()) {
                ques = rs.getString("QuesName");
                ans1 = rs.getString("Ans1");
                ans2 = rs.getString("Ans2");
                ans3 = rs.getString("Ans3");
                ans4 = rs.getString("Ans4");
                selectAns = rs.getString("SelectAns");
            } else {
                out.println("Question not found.");
                return;
            }
        }
    } catch (Exception ex) {
        out.println("The error is: " + ex);
        return;
    } finally {
        if (rs != null) try {
            rs.close();
        } catch (Exception ignored) {
        }
        if (pst != null) try {
            pst.close();
        } catch (Exception ignored) {
        }
        if (conn != null) try {
            conn.close();
        } catch (Exception ignored) {
        }
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8" />
        <title>Edit Question</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background: #f0f0e6;
                padding: 20px;
            }
            form {
                background: white;
                max-width: 600px;
                margin: auto;
                padding: 20px;
                border: 1px solid #ccc;
            }
            label {
                display: block;
                margin-top: 10px;
                font-weight: bold;
            }
            input[type=text] {
                width: 100%;
                padding: 6px;
                margin-top: 4px;
            }
            input[type=submit] {
                margin-top: 20px;
                padding: 8px 16px;
                background: #666633;
                color: white;
                border: none;
                cursor: pointer;
            }
            input[type=submit]:hover {
                background: #555522;
            }
        </style>
    </head>
    <body>

        <h2 style="text-align:center;">Edit Question</h2>

        <form method="post" action="Edit3.jsp">
            <input type="hidden" name="id" value="<%= qid%>" />
            <input type="hidden" name="category" value="<%= category%>" />

            <label for="t1">Question:</label>
            <input type="text" id="t1" name="t1" value="<%= ques != null ? ques : ""%>" required />

            <label for="t2">Answer 1:</label>
            <input type="text" id="t2" name="t2" value="<%= ans1 != null ? ans1 : ""%>" required />

            <label for="t3">Answer 2:</label>
            <input type="text" id="t3" name="t3" value="<%= ans2 != null ? ans2 : ""%>" required />

            <label for="t4">Answer 3:</label>
            <input type="text" id="t4" name="t4" value="<%= ans3 != null ? ans3 : ""%>" required />

            <label for="t5">Answer 4:</label>
            <input type="text" id="t5" name="t5" value="<%= ans4 != null ? ans4 : ""%>" required />

            <label for="t6">Select Answer:</label>
            <input type="text" id="t6" name="t6" value="<%= selectAns != null ? selectAns : ""%>" required />

            <input type="submit" name="bt1" value="Update" />
        </form>

    </body>
</html>