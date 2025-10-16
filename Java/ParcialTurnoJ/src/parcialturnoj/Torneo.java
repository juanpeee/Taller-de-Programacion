/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcialturnoj;

/**
 *
 * @author juanp
 */
public class Torneo {
    private String nombreTorneo;
    private String fecha;
    private int montoRecaudado;
    private int montoEnPremios;
    
    public Torneo(String unNombre,String unaFecha, int unMontoRecaudado, int unMontoEnPremios){
        nombreTorneo = unNombre;
        fecha = unaFecha;
        montoRecaudado = unMontoRecaudado;
        montoEnPremios = unMontoEnPremios;
    }
    
    public int recaudado(){
        int aux;
        aux = this.montoRecaudado - this.montoEnPremios;
        return aux;
    }
    
}

