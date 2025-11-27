<%@ page import="java.sql.*" %>
<%@ include file="connect.jsp" %>
<%
    if(session.getAttribute("user") == null) {
        response.sendRedirect("index.jsp");
        return;
    }
    
    // Get stats for dashboard
    int studentCount = 0;
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT count(*) FROM students");
    if(rs.next()) studentCount = rs.getInt(1);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <header>
        <div class="container">
            <div id="branding">
                <h1>Attendance System</h1>
            </div>
            <nav>
                <ul>
                    <li><a href="dashboard.jsp">Home</a></li>
                    <li><a href="manage_students.jsp">Students</a></li>
                    <li><a href="mark_attendance.jsp">Mark Attendance</a></li>
                    <li><a href="view_attendance.jsp">Report</a></li>
                    <li><a href="auth_process.jsp?action=logout">Logout</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <div class="container">
        <h1>Welcome, <%= session.getAttribute("user") %></h1>
        
        <div class="card">
            <h3>Quick Stats</h3>
            <p>Total Students Registered: <strong><%= studentCount %></strong></p>
        </div>

        <div style="display: flex; gap: 20px;">
            <div class="card" style="flex:1">
                <h3>1. Manage Students</h3>
                <p>Add new students to the system.</p>
                <a href="manage_students.jsp"><button>Go to Students</button></a>
            </div>
            <div class="card" style="flex:1">
                <h3>2. Mark Attendance</h3>
                <p>Take daily attendance.</p>
                <a href="mark_attendance.jsp"><button>Mark Now</button></a>
            </div>
            <div class="card" style="flex:1">
                <h3>3. View Reports</h3>
                <p>Check attendance history.</p>
                <a href="view_attendance.jsp"><button>View Reports</button></a>
            </div>
        </div>
    </div>
</body>
</html>