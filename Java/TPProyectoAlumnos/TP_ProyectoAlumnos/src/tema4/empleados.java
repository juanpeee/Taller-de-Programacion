/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema4;

/**
 *
 * @author juanp
 */
public abstract class empleados {
    String nombre;
    double sueldo;
    int antiguedad;

    public empleados(String unNombre, double unSueldo, int unaAntiguedad){
            this.nombre = unNombre;
            this.sueldo = unSueldo;
            this.antiguedad = unaAntiguedad;
}
    
    
    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public double getSueldo() {
        return sueldo;
    }

    public void setSueldo(double sueldo) {
        this.sueldo = sueldo;
    }

    public int getAntiguedad() {
        return antiguedad;
    }

    public void setAntiguedad(int antiguedad) {
        this.antiguedad = antiguedad;
    }
    
    //PUNTO C
    public abstract double calcularEfectividad();
    public double calcularSueldoACobrar(){
        double aux;
        aux = (getSueldo()+(getSueldo()*0.10*getAntiguedad()));
        return aux;
    }
    
    //PUNTO D
    public String toString(){
        String aux;
        aux = "Mi nombre es: "+getNombre()+", Mi sueldo a cobrar es de: "+this.calcularSueldoACobrar();
        return aux;
    }
}
