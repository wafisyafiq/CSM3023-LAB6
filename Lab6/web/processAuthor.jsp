<%-- 
    Document   : processAuthor
    Created on : 12 May 2026, 4:42:44?pm
    Author     : wafi
--%>

<%@ page import="java.sql.*" %>
<jsp:useBean id="myAuthor" class="lab6.com.Author" scope="request" />
<jsp:setProperty name="myAuthor" property="*" />

<html>
    <body>
        <%
            try {
                // Load Driver and Connection
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/csa3203", "root", "admin");

                // Create PreparedStatement
                String sql = "INSERT INTO author (authno, name, address, city, state, zip) VALUES (?, ?, ?, ?, ?, ?)";
                PreparedStatement ps = con.prepareStatement(sql);
                
                ps.setString(1, myAuthor.getAuthno());
                ps.setString(2, myAuthor.getName());
                ps.setString(3, myAuthor.getAddress());
                ps.setString(4, myAuthor.getCity());
                ps.setString(5, myAuthor.getState());
                ps.setString(6, myAuthor.getZip());

                // Execute query
                int status = ps.executeUpdate();
                if(status > 0) {
                    out.println("<h3>Record saved successfully!</h3>");
                    out.println("Author No: " + myAuthor.getAuthno());
                }

                con.close();
            } catch(Exception e) {
                out.println("Error: " + e.getMessage());
            }
        %>
    </body>
</html>
