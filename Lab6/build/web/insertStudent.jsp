<%-- 
    Document   : insertStudent
    Created on : 12 May 2026, 4:49:57?pm
    Author     : wafi
--%>

<html>
<body>
    <h2>Student Registration</h2>
    <form action="processStudent.jsp" method="POST">
        Student ID (e.g. UK123): <input type="text" name="stuid" required><br>
        Student Name: <input type="text" name="stuname" required><br>
        Program: 
        <select name="stuprogram">
            <option value="BSc with IM">BSc with IM</option>
            <option value="BSc Soft. Eng.">BSc Soft. Eng.</option>
            <option value="BSc Soft. Eng.">BSc in Robotics.</option>
        </select><br>
        Address: <input type="text" name="address" required><br>
        <input type="submit" value="Register">
    </form>
</body>
</html>
