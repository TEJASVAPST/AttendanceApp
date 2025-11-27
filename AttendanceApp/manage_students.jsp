<%@ include file="connect.jsp" %>
<%
    if(session.getAttribute("user") == null) response.sendRedirect("index.jsp");

    String msg = "";
    // Handle Add Student
    if("add".equals(request.getParameter("action"))) {
        String name = request.getParameter("name");
        String roll = request.getParameter("roll");
        try {
            PreparedStatement ps = con.prepareStatement("INSERT INTO students(name, roll_number) VALUES(?, ?)");
            ps.setString(1, name);
            ps.setString(2, roll);
            ps.executeUpdate();
            msg = "Student added successfully!";
        } catch(Exception e) {
            msg = "Error: " + e.getMessage();
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Students</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <header>
        <div class="container">
            <div id="branding"><h1>Attendance System</h1></div>
            <nav>
                <ul>
                    <li><a href="dashboard.jsp">Back to Dashboard</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="card">
            <h3>Add New Student</h3>
            <% if(msg.length() > 0) { %><div class="success"><%= msg %></div><% } %>
            
            <form method="post">
                <input type="hidden" name="action" value="add">
                <label>Student Name</label>
                <input type="text" name="name" required>
                <label>Roll Number</label>
                <input type="text" name="roll" required>
                <input type="submit" value="Add Student">
            </form>
        </div>

        <div class="card">
            <h3>Existing Students</h3>
            <table>
                <tr>
                    <th>ID</th>
                    <th>Roll No</th>
                    <th>Name</th>
                </tr>
                <%
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM students ORDER BY roll_number");
                    while(rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("roll_number") %></td>
                    <td><%= rs.getString("name") %></td>
                </tr>
                <% } %>
            </table>
        </div>
    </div>
</body>
</html>