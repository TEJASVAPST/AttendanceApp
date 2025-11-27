<!DOCTYPE html>
<html>
<head>
    <title>Register - Attendance System</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <div class="container">
        <div class="card" style="max-width: 400px; margin: 50px auto;">
            <h2 style="text-align:center">Register</h2>
            <form action="auth_process.jsp" method="post">
                <input type="hidden" name="action" value="register">
                <label>Username</label>
                <input type="text" name="username" required>
                <label>Password</label>
                <input type="password" name="password" required>
                <input type="submit" value="Register">
            </form>
            <p style="text-align:center">Already have an account? <a href="index.jsp">Login here</a></p>
        </div>
    </div>
</body>
</html>