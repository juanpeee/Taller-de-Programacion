/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcialprueba;

/**
 *
 * @author juanp
 */
public class Director {
    private String nombre;
    private int DNI;
    private int añoDeIngreso;
    private double sueldo;
    private double montoViaticos;

    public Director(String nombre, int DNI, int añoDeIngreso, double sueldo, double montoViaticos) {
        this.nombre = nombre;
        this.DNI = DNI;
        this.añoDeIngreso = añoDeIngreso;
        this.sueldo = sueldo;
        this.montoViaticos = montoViaticos;
    }
    
    
    
    
    public double getSueldo() {
        return sueldo;
    }
    public int getAñoDeIngreso(){
        return añoDeIngreso;
    }
    public double getMontoViaticos(){
        return montoViaticos;
    }

    public String getNombre() {
        return nombre;
    }

    public int getDNI() {
        return DNI;
    }
    
}
