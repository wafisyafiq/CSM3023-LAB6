<%-- 
    Document   : queryStudent
    Created on : 12 May 2026, 5:07:10 pm
    Author     : wafi
--%>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Task 4 - View Students</title>
    <style>
        table {
            width: 70%;
            border-collapse: collapse;
            margin: 20px 0;
            font-family: Arial, sans-serif;
        }
        th {
            background-color: #4CAF50;
            color: white;
            padding: 10px;
        }
        td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: center;
        }
        tr:nth-child(even) { background-color: #f2f2f2; }
    </style>
</head>
<body>
    <h2>Registered Student Records</h2>

    <table>
        <tr>
            <th>Student ID</th>
            <th>Name</th>
            <th>Program</th>
            <th>Address</th>
        </tr>
        <%
            try {
                // 1. Database Connection Setup
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/CSA3203", "root", "admin");

                // 2. Execute SELECT Query
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM student");

                // 3. Loop through the Result Set
                while(rs.next()) {
        %>
                    <tr>
                        <td><%= rs.getString("stuid") %></td>
                        <td><%= rs.getString("stuname") %></td>
                        <td><%= rs.getString("stuprogram") %></td>
                        <td><%= rs.getString("address") %></td>
                    </tr>
        <%
                }
                // 4. Close resources
                con.close();
            } catch (Exception e) {
                out.println("<tr><td colspan='4' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>
    <br>
    <a href="insertStudent.jsp">Add New Student</a>
</body>
</html>