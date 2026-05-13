<%-- 
    Document   : logout
    Created on : 13 May 2026, 7:29:49 pm
    Author     : wafi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        
    </head>
    <body>
        <%
    session.invalidate();
    response.sendRedirect("login.jsp?msg=Logged out successfully");
%>
    </body>
</html>
