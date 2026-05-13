<%-- 
    Document   : login
    Created on : 13 May 2026, 7:28:52 pm
    Author     : wafi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<body>
    <h2>System Login</h2>
    <% if(request.getParameter("msg") != null) { %>
        <p style="color:red;"><%= request.getParameter("msg") %></p>
    <% } %>
    <form action="doLogin.jsp" method="POST">
        Username: <input type="text" name="username" required><br>
        Password: <input type="password" name="password" required><br>
        <input type="submit" value="Login">
    </form>
</body>
</html>