<%@ include file="connect.jsp" %>
<%
    String action = request.getParameter("action");
    String u = request.getParameter("username");
    String p = request.getParameter("password");

    if ("login".equals(action)) {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE username=? AND password=?");
        ps.setString(1, u);
        ps.setString(2, p);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            session.setAttribute("user", u);
            response.sendRedirect("dashboard.jsp");
        } else {
            response.sendRedirect("index.jsp?msg=error");
        }
    } else if ("register".equals(action)) {
        try {
            PreparedStatement ps = con.prepareStatement("INSERT INTO users(username, password) VALUES(?, ?)");
            ps.setString(1, u);
            ps.setString(2, p);
            ps.executeUpdate();
            response.sendRedirect("index.jsp?msg=registered");
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    } else if ("logout".equals(action)) {
        session.invalidate();
        response.sendRedirect("index.jsp?msg=logout");
    }
%>