<%-- 
    Document   : processUser
    Created on : 13 May 2026, 7:28:02?pm
    Author     : wafi
--%>

<%@ page import="java.sql.*" %>
<%
    String u = request.getParameter("username");
    String p = request.getParameter("password");
    String f = request.getParameter("firstname");
    String l = request.getParameter("lastname");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/CSA3203", "root", "admin");
        PreparedStatement ps = con.prepareStatement("INSERT INTO userprofile VALUES (?, ?, ?, ?)");
        ps.setString(1, u);
        ps.setString(2, p);
        ps.setString(3, f);
        ps.setString(4, l);
        
        int status = ps.executeUpdate();
        if(status > 0) {
            out.print("Registration Success! <a href='login.jsp'>Login now</a>");
        }
        con.close();
    } catch(Exception e) { out.print("Error: " + e.getMessage()); }
%>
