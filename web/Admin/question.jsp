<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<html>
    <head>
        <title>Question Addition</title>
        <script>
            function validateForm() {
                var f = document.forms["question"];
                if (f.s1.value === "...SELECT...") {
                    alert("Please select question type");
                    return false;
                }
                if (f.t1.value.trim() === "") {
                    alert("Please enter question");
                    return false;
                }
                if (f.t2.value.trim() === "") {
                    alert("Please enter Answer A");
                    return false;
                }
                if (f.t3.value.trim() === "") {
                    alert("Please enter Answer B");
                    return false;
                }
                if (f.t4.value.trim() === "") {
                    alert("Please enter Answer C");
                    return false;
                }
                if (f.t5.value.trim() === "") {
                    alert("Please enter Answer D");
                    return false;
                }
                var radios = document.getElementsByName("r1");
                var checked = false;
                for (var i = 0; i < radios.length; i++) {
                    if (radios[i].checked) {
                        checked = true;
                        break;
                    }
                }
                if (!checked) {
                    alert("Please select correct answer");
                    return false;
                }
                return true;
            }
        </script>
    </head>
    <body>

        <%
            String message = "";
            String questionType = request.getParameter("s1");
            String submitBtn = request.getParameter("bt1");

            if (questionType == null) {
                questionType = "...SELECT...";
            }

            if ("Save".equalsIgnoreCase(submitBtn)) {

                String question = request.getParameter("t1");
                String ansA = request.getParameter("t2");
                String ansB = request.getParameter("t3");
                String ansC = request.getParameter("t4");
                String ansD = request.getParameter("t5");
                String selectedAns = request.getParameter("r1");

                if (!questionType.equals("...SELECT...") && question != null && selectedAns != null) {
                    Connection c1 = null;
                    PreparedStatement pst = null;
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        c1 = DriverManager.getConnection("jdbc:mysql://localhost:3307/projectdb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC", "root", "");

                        String sql = null;
                        if ("Aptitude".equalsIgnoreCase(questionType)) {
                            sql = "INSERT INTO apptb(QuesName, Ans1, Ans2, Ans3, Ans4, SelectAns) VALUES (?, ?, ?, ?, ?, ?)";
                        } else if ("Reasoning".equalsIgnoreCase(questionType)) {
                            sql = "INSERT INTO restb(QuesName, Ans1, Ans2, Ans3, Ans4, SelectAns) VALUES (?, ?, ?, ?, ?, ?)";
                        } else if ("Networking".equalsIgnoreCase(questionType)) {
                            sql = "INSERT INTO nettb(QuesName, Ans1, Ans2, Ans3, Ans4, SelectAns) VALUES (?, ?, ?, ?, ?, ?)";
                        } else if ("Technical".equalsIgnoreCase(questionType)) {
                            sql = "INSERT INTO techtb(QuesName, Ans1, Ans2, Ans3, Ans4, SelectAns) VALUES (?, ?, ?, ?, ?, ?)";
                        }

                        if (sql != null) {
                            pst = c1.prepareStatement(sql);
                            pst.setString(1, question);
                            pst.setString(2, ansA);
                            pst.setString(3, ansB);
                            pst.setString(4, ansC);
                            pst.setString(5, ansD);
                            pst.setString(6, selectedAns.toUpperCase());
                            int rows = pst.executeUpdate();
                            if (rows > 0) {
                                message = "Record saved successfully!";
                            }
                        }

                    } catch (Exception e) {
                        message = "Error: " + e.getMessage();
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
                } else {
                    message = "Please fill all fields correctly.";
                }
            }
        %>

        <h2>Add Question</h2>
        <% if (!message.isEmpty()) {%>
        <script>alert("<%= message%>");</script>
        <% }%>

        <form name="question" method="post" action="question.jsp" onsubmit="return validateForm();">
            Question Type:
            <select name="s1">
                <option value="...SELECT..." <%= "...SELECT...".equals(questionType) ? "selected" : ""%>>...SELECT...</option>
                <option value="Aptitude" <%= "Aptitude".equalsIgnoreCase(questionType) ? "selected" : ""%>>Aptitude</option>
                <option value="Reasoning" <%= "Reasoning".equalsIgnoreCase(questionType) ? "selected" : ""%>>Reasoning</option>
                <option value="Networking" <%= "Networking".equalsIgnoreCase(questionType) ? "selected" : ""%>>Networking</option>
                <option value="Technical" <%= "Technical".equalsIgnoreCase(questionType) ? "selected" : ""%>>Technical</option>
            </select><br><br>
            Question:<br>
            <textarea name="t1" rows="4" cols="60" required><%= request.getParameter("t1") != null ? request.getParameter("t1") : ""%></textarea><br><br>

            Answer A:<br>
            <input type="text" name="t2" value="<%= request.getParameter("t2") != null ? request.getParameter("t2") : ""%>" required><br><br>

            Answer B:<br>
            <input type="text" name="t3" value="<%= request.getParameter("t3") != null ? request.getParameter("t3") : ""%>" required><br><br>

            Answer C:<br>
            <input type="text" name="t4" value="<%= request.getParameter("t4") != null ? request.getParameter("t4") : ""%>" required><br><br>

            Answer D:<br>
            <input type="text" name="t5" value="<%= request.getParameter("t5") != null ? request.getParameter("t5") : ""%>" required><br><br>

            Correct Answer:<br>
            <input type="radio" name="r1" value="A" <%= "A".equalsIgnoreCase(request.getParameter("r1")) ? "checked" : ""%> required>A
            <input type="radio" name="r1" value="B" <%= "B".equalsIgnoreCase(request.getParameter("r1")) ? "checked" : ""%>>B
            <input type="radio" name="r1" value="C" <%= "C".equalsIgnoreCase(request.getParameter("r1")) ? "checked" : ""%>>C
            <input type="radio" name="r1" value="D" <%= "D".equalsIgnoreCase(request.getParameter("r1")) ? "checked" : ""%>>D
            <br><br>

            <input type="submit" name="bt1" value="Save">
        </form>

    </body>
</html>