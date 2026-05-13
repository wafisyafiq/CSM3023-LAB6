/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab6.com;
import java.io.Serializable;

public class Marathon implements Serializable {
    private String icno;
    private String name;
    private String category;
    private double fee;

    public Marathon() {}

    // Getters and Setters
    public String getIcno() { return icno; }
    public void setIcno(String icno) { this.icno = icno; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    public double getFee() { return fee; }
    public void setFee(double fee) { this.fee = fee; }
}
