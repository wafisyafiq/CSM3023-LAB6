<%-- 
    Document   : errorStudent
    Created on : 12 May 2026, 4:51:33?pm
    Author     : wafi
--%>

<%@ page isErrorPage="true" %>
<html>
<body style="font-family: sans-serif;">
    <h2 style="color:red;">Registration Failed</h2>
    <p><strong>Reason:</strong> <%= exception.getMessage() %></p>
    <p>Please ensure your Student ID starts with capital letters followed by numbers.</p>
    <a href="insertStudent.jsp">Go Back</a>
</body>
</html>