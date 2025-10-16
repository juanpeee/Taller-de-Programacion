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
public class entrenadores extends empleados{
    int campeonatosGanados;
    
    // PUNTO A
    public entrenadores(String unNombre, double unSueldo, int unaAntiguedad, 
            int campeonatosQueGano ){
        super(unNombre,unSueldo,unaAntiguedad);
        campeonatosGanados = campeonatosQueGano;
    }

    public int getCampeonatosGanados() {
        return campeonatosGanados;
    }

    public void setCampeonatosGanados(int campeonatosGanados) {
        this.campeonatosGanados = campeonatosGanados;
    }
    
    //PUNTO B
    public double calcularEfectividad(){
        double aux = ((double)getCampeonatosGanados()/getAntiguedad());
        return aux;
    }
    
    //PUNTO C
    public double calcularSueldoACobrar(){
        double aux = super.calcularSueldoACobrar();
        if (getCampeonatosGanados()>10)
            aux += 50000;
        else if (getCampeonatosGanados()>5)
            aux += 30000;
        else if (getCampeonatosGanados()>1)
            aux += 5000;
      
        return aux;
    }
    
    //PUNTO D
    public String toString(){
        String aux = super.toString();
        aux += ", Promedio de campeonatos ganados x año de antiguedad: " + calcularEfectividad();
        return aux;
                }
    
}
