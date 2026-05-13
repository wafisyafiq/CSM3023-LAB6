/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab6.com;
import java.sql.*;

public class Database {
    private static Connection con;
    
    public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/CSA3203", "root", "admin");
        return con;
    }
    
    public static void closeConnection() throws Exception {
        if (con != null) con.close();
    }
}
