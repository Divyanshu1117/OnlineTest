<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@page import="java.sql.*" %>
<%
    String id = request.getParameter("id");
    String type = (String) session.getAttribute("type");

    String tableName = "";
    if ("Aptitude".equalsIgnoreCase(type)) {
        tableName = "apptb";
    } else if ("Reasoning".equalsIgnoreCase(type)) {
        tableName = "restb";
    } else if ("Networking".equalsIgnoreCase(type)) {
        tableName = "nettb";
    } else if ("Technical".equalsIgnoreCase(type)) {
        tableName = "techtb";
    }

    if (!tableName.isEmpty() && id != null && !id.trim().isEmpty()) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3307/projectdb?useSSL=false&serverTimezone=UTC",
                    "root", ""); PreparedStatement pst = conn.prepareStatement("DELETE FROM " + tableName + " WHERE Qid=?")) {

                pst.setString(1, id);
                int rows = pst.executeUpdate();

                if (rows > 0) {
                    session.setAttribute("message", "Record deleted successfully!");
                } else {
                    session.setAttribute("message", "No matching record found!");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("message", "Error deleting record: " + e.getMessage());
        }
    } else {
        session.setAttribute("message", "Invalid request!");
    }

    response.sendRedirect("QuesEdit.jsp");
%>