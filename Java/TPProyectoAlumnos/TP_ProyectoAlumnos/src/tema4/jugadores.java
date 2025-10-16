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
public class jugadores extends empleados{
    int partidosJugados;
    int goles;
    
    //PUNTO A
    public jugadores(String unNombre, double unSueldo, int unaAntiguedad, 
            int partidosQueJugo, int golesMetidos ){
        super(unNombre,unSueldo,unaAntiguedad);
        partidosJugados = partidosQueJugo;
        goles = golesMetidos;
    }
    
    
    public int getPartidosJugados() {
        return partidosJugados;
    }

    public void setPartidosJugados(int partidosJugados) {
        this.partidosJugados = partidosJugados;
    }

    public int getGoles() {
        return goles;
    }

    public void setGoles(int goles) {
        this.goles = goles;
    }
    
    //PUNTO B
    public double calcularEfectividad(){
        double aux = ((double)goles / partidosJugados);
        return aux;
                
    }
    //PUNTO C
    public double calcularSueldoACobrar(){
        double aux = super.calcularSueldoACobrar();
        if (calcularEfectividad()>0.5)
            aux += getSueldo();
        return aux;
    }
    
    public String toString(){
        String aux = super.toString();
        aux += ", Promedio de goles por partido: " + calcularEfectividad();
        return aux;
                }
    
}
