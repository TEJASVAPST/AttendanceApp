<!DOCTYPE html>
<html>
<head>
    <title>Login - Attendance System</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <div class="container">
        <div class="card" style="max-width: 400px; margin: 50px auto;">
            <h2 style="text-align:center">Login</h2>
            <% 
                String msg = request.getParameter("msg");
                if("error".equals(msg)) { 
            %>
                <div class="alert">Invalid Username or Password</div>
            <% } else if("logout".equals(msg)) { %>
                <div class="success">Logged out successfully</div>
            <% } else if("registered".equals(msg)) { %>
                <div class="success">Registration successful! Please login.</div>
            <% } %>

            <form action="auth_process.jsp" method="post">
                <input type="hidden" name="action" value="login">
                <label>Username</label>
                <input type="text" name="username" required>
                <label>Password</label>
                <input type="password" name="password" required>
                <input type="submit" value="Login">
            </form>
            <p style="text-align:center">Don't have an account? <a href="register.jsp">Register here</a></p>
        </div>
    </div>
</body>
</html>