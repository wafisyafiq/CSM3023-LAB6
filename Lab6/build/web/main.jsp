<%-- 
    Document   : main
    Created on : 13 May 2026, 7:29:30 pm
    Author     : wafi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<body>
    <%
        String currentUser = (String)session.getAttribute("user");
        if(currentUser == null) {
            response.sendRedirect("login.jsp?msg=Please login first");
        }
    %>
    <h1>Welcome, <%= session.getAttribute("fname") %> <%= session.getAttribute("lname") %></h1>
    <p>Logged in as: <%= currentUser %></p>
    <a href="logout.jsp">Logout</a>
</body>
</html>
