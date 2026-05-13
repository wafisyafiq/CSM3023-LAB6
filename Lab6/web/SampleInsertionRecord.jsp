<%-- 
    Document   : SampleInsertionRecord
    Created on : 12 May 2026, 4:35:17 pm
    Author     : wafi
--%>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Lab 6 - Task 1</title>
</head>
<body>
    <h1>Lab 6 - Task 1 - Sample Insertion records into MySQL through JSP's page.</h1>
    
    <%
       
        String url = "jdbc:mysql://localhost:3306/CSA3203";
        String user = "root";
        String password = "admin"; 

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
         
            Connection con = DriverManager.getConnection(url, user, password);
            
     
            String msg = "Welcome to access MySQL database with JSP...!";
            PreparedStatement ps = con.prepareStatement("INSERT INTO FirstTable (message) VALUES (?)");
            ps.setString(1, msg);
            
            int result = ps.executeUpdate();
            
            if(result > 0) {
                out.println("<h3>" + msg + "</h3>");
                out.println("<p>Status: Record inserted successfully!</p>");
            }
            
        
            con.close();
            
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    %>
</body>
</html>
