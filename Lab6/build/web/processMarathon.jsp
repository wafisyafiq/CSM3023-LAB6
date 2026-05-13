<%-- 
    Document   : processMarathon
    Created on : 13 May 2026, 7:21:35?pm
    Author     : wafi
--%>

<%@ page import="lab6.com.*" %>
<jsp:useBean id="runner" class="lab6.com.Marathon" scope="request" />
<jsp:setProperty name="runner" property="*" />

<html>
<body>
    <%
        MarathonDAO dao = new MarathonDAO();
        int result = dao.addMarathon(runner);
        
        if(result > 0) {
            out.println("<h3>Registration Successful for " + runner.getName() + "!</h3>");
        } else {
            out.println("<h3 style='color:red;'>Registration Failed.</h3>");
        }
    %>
    <a href="insertMarathon.html">Back</a>
</body>
</html>
