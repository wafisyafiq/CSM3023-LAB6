/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab6.com;
import java.sql.*;

public class MarathonDAO {
    public int addMarathon(Marathon marathon) {
        int status = 0;
        try {
            Connection con = Database.getConnection();
            PreparedStatement ps = con.prepareStatement("INSERT INTO marathon VALUES (?,?,?,?)");
            ps.setString(1, marathon.getIcno());
            ps.setString(2, marathon.getName());
            ps.setString(3, marathon.getCategory());
            ps.setDouble(4, marathon.getFee());
            
            status = ps.executeUpdate();
            Database.closeConnection();
        } catch (Exception e) { e.printStackTrace(); }
        return status;
    }
}
