<%@ include file="connect.jsp" %>
<%
    if(session.getAttribute("user") == null) response.sendRedirect("index.jsp");
    String msg = "";

    // Handle Form Submission
    if("submit_attendance".equals(request.getParameter("action"))) {
        String date = request.getParameter("att_date");
        
        // Get all student IDs to loop through parameters
        Statement stParams = con.createStatement();
        ResultSet rsParams = stParams.executeQuery("SELECT id FROM students");
        
        int count = 0;
        PreparedStatement psInsert = con.prepareStatement("INSERT INTO attendance(student_id, att_date, status) VALUES(?,?,?)");
        
        while(rsParams.next()) {
            int sid = rsParams.getInt("id");
            // Check if status was selected for this student ID
            String status = request.getParameter("status_" + sid);
            
            if(status != null) {
                psInsert.setInt(1, sid);
                psInsert.setString(2, date);
                psInsert.setString(3, status);
                psInsert.executeUpdate();
                count++;
            }
        }
        msg = count + " records saved for date: " + date;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Mark Attendance</title>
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
        <% if(msg.length() > 0) { %><div class="success"><%= msg %></div><% } %>

        <div class="card">
            <h3>Mark Attendance</h3>
            <form method="post">
                <input type="hidden" name="action" value="submit_attendance">
                <label>Select Date:</label>
                <!-- Default to today -->
                <input type="date" name="att_date" required value="<%= new java.sql.Date(System.currentTimeMillis()) %>">

                <table>
                    <tr>
                        <th>Roll No</th>
                        <th>Name</th>
                        <th>Mark Status</th>
                    </tr>
                    <%
                        Statement st = con.createStatement();
                        ResultSet rs = st.executeQuery("SELECT * FROM students ORDER BY roll_number");
                        while(rs.next()) {
                            int sid = rs.getInt("id");
                    %>
                    <tr>
                        <td><%= rs.getString("roll_number") %></td>
                        <td><%= rs.getString("name") %></td>
                        <td>
                            <!-- Name is unique per student ID so we can retrieve it later -->
                            <label><input type="radio" name="status_<%= sid %>" value="Present" checked> Present</label> &nbsp;
                            <label><input type="radio" name="status_<%= sid %>" value="Absent"> Absent</label>
                        </td>
                    </tr>
                    <% } %>
                </table>
                <br>
                <input type="submit" value="Save Attendance">
            </form>
        </div>
    </div>
</body>
</html>