<%@ include file="connect.jsp" %>
<%
    if(session.getAttribute("user") == null) response.sendRedirect("index.jsp");
%>
<!DOCTYPE html>
<html>
<head>
    <title>View Reports</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <header>
        <div class="container">
            <div id="branding"><h1>Attendance System</h1></div>
            <nav>
                <ul><li><a href="dashboard.jsp">Back to Dashboard</a></li></ul>
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="card">
            <h3>Attendance Log</h3>
            
            <table>
                <tr>
                    <th>Date</th>
                    <th>Roll No</th>
                    <th>Student Name</th>
                    <th>Status</th>
                </tr>
                <%
                    // Join query to get student details along with attendance status
                    String query = "SELECT a.att_date, s.roll_number, s.name, a.status " +
                                   "FROM attendance a " +
                                   "JOIN students s ON a.student_id = s.id " +
                                   "ORDER BY a.att_date DESC, s.roll_number ASC";
                    
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery(query);
                    while(rs.next()) {
                        String status = rs.getString("status");
                        String cssClass = "Present".equalsIgnoreCase(status) ? "status-present" : "status-absent";
                %>
                <tr>
                    <td><%= rs.getString("att_date") %></td>
                    <td><%= rs.getString("roll_number") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td class="<%= cssClass %>"><%= status %></td>
                </tr>
                <% } %>
            </table>
        </div>
    </div>
</body>
</html>