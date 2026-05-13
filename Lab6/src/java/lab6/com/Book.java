/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab6.com;
import java.io.Serializable;

public class Book implements Serializable {
    private String stuid;
    private String stuname;
    private String stuprogram;
    private String address;

    public Book() {}

    // GETTERS
    public String getStuid() { return stuid; }
    public String getStuname() { return stuname; }
    public String getStuprogram() { return stuprogram; }
    public String getAddress() { return address; }

    // SETTERS
    public void setStuid(String stuid) {

        if (stuid != null && stuid.matches("^[A-Z]+\\d+$")) {
            this.stuid = stuid;
        } else {
            throw new IllegalArgumentException("Invalid ID Format! Use Capital letters + Numbers (e.g., UK123)");
        }
    }

    public void setStuname(String stuname) { this.stuname = stuname; }
    public void setStuprogram(String stuprogram) { this.stuprogram = stuprogram; }
    public void setAddress(String address) { this.address = address; }
}