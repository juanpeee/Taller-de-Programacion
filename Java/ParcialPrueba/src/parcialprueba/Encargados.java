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
public class Encargados {
    private String nombre = "Sin nombre";
    private int DNI = 0;
    private int añoDeIngreso = 0;
    private double sueldo = 0;
    private int cantEmpleados =0;
    
    private Encargados(String unNombre, int unDNI, int unAñoDeIngreso, double unSueldo, int cantEmpleadosACargo){
            nombre = unNombre;
            DNI = unDNI;
            añoDeIngreso = unAñoDeIngreso;
            sueldo  = unSueldo;
            cantEmpleados = cantEmpleadosACargo;
}
    public double getSueldo() {
        return sueldo;
    }
    public int getAñoDeIngreso(){
        return añoDeIngreso;
    }
    public int getCantEmpleados(){
        return cantEmpleados;
    }

    public String getNombre() {
        return nombre;
    }

    public int getDNI() {
        return DNI;
    }
    
}
