<%-- 
    Document   : processStudent
    Created on : 12 May 2026, 4:51:08?pm
    Author     : wafi
--%>

<%@ page import="java.sql.*" errorPage="errorStudent.jsp" %>
<jsp:useBean id="myStudent" class="lab6.com.Book" scope="request" />
<jsp:setProperty name="myStudent" property="*" />

<html>
<body>
    <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/CSA3203", "root", "admin");

            String sql = "INSERT INTO student (stuid, stuname, stuprogram, address) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, myStudent.getStuid());
            ps.setString(2, myStudent.getStuname());
            ps.setString(3, myStudent.getStuprogram());
            ps.setString(4, myStudent.getAddress());

            ps.executeUpdate();
            out.println("<h3>Student " + myStudent.getStuid() + " successfully registered!</h3>");
            con.close();
        } catch(Exception e) {
            throw new Exception("Database Error: " + e.getMessage());
        }
    %>
    <br><a href="queryStudent.jsp">View All Students</a>
</body>
</html>