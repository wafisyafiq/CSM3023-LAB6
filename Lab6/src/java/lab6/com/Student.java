/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab6.com;

import java.io.Serializable;

public class Student implements Serializable {
    private String stuid;
    private String stuname;
    private String stuprogram;
    private String address;

    public Student() {}

    public String getStuid() { return stuid; }
    public void setStuid(String stuid) {
        if (stuid.matches("^[A-Z]+\\d+$")) {
            this.stuid = stuid;
        } else {
            throw new IllegalArgumentException("Invalid ID format! Must start with uppercase letters followed by numbers.");
        }
    }

    public String getStuname() { return stuname; }
    public void setStuname(String stuname) { this.stuname = stuname; }

    public String getStuprogram() { return stuprogram; }
    public void setStuprogram(String stuprogram) { this.stuprogram = stuprogram; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
}
