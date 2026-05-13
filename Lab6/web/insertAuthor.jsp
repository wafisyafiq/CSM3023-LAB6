<%-- 
    Document   : insertAuthor
    Created on : 12 May 2026, 4:41:12 pm
    Author     : wafi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Insert Author</title>
    </head>
    <body>
        <h2>Author Registration</h2>
        <form action="processAuthor.jsp" method="POST">
            Author No: <input type="text" name="authno"><br>
            Name: <input type="text" name="name"><br>
            Address: <input type="text" name="address"><br>
            City: <input type="text" name="city"><br>
            State: <input type="text" name="state"><br>
            Zip: 
            <select name="zip">
                <option value="20000">20000</option>
                <option value="21000">21000</option>
                <option value="30000">30000</option>
            </select><br><br>
            <input type="submit" value="Submit">
            <input type="reset" value="Cancel">
        </form>
    </body>
</html>
