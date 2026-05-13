<%-- 
    Document   : doLogin
    Created on : 13 May 2026, 7:29:16?pm
    Author     : wafi
--%>

<%@ page import="java.sql.*" %>
<%
    String user = request.getParameter("username");
    String pass = request.getParameter("password");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/CSA3203", "root", "admin");
        PreparedStatement ps = con.prepareStatement("SELECT * FROM userprofile WHERE username=? AND password=?");
        ps.setString(1, user);
        ps.setString(2, pass);
        
        ResultSet rs = ps.executeQuery();
        if(rs.next()) {
            // Store details in session for the main page
            session.setAttribute("user", rs.getString("username"));
            session.setAttribute("fname", rs.getString("firstname"));
            session.setAttribute("lname", rs.getString("lastname"));
            response.sendRedirect("main.jsp");
        } else {
            response.sendRedirect("login.jsp?msg=Invalid username or password!");
        }
        con.close();
    } catch(Exception e) { out.print(e.getMessage()); }
%>
