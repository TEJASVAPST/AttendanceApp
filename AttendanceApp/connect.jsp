<%@ page import="java.sql.*" %>
<%
    Connection con = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        // Using your specific parameters and credentials
        String url = "jdbc:mysql://localhost:3306/attendance_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
        String user = "root";
        String pass = "Oracle@237";
        
        con = DriverManager.getConnection(url, user, pass);
    } catch (Exception e) {
        out.println("<div style='color:red'>Connection Error: " + e.getMessage() + "</div>");
    }
%>