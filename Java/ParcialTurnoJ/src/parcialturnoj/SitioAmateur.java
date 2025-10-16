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
public class SitioAmateur extends Sitio {
    private int cantTorneosJugados;
    private int cantClicks;
    
    public SitioAmateur(String unNombre, String unaDireccionWeb){
            super(unNombre,unaDireccionWeb);
            cantTorneosJugados =0;
            cantClicks =0;
    }
    
    public int cotizarSitio(){
        int total;
        total = (10*this.cantClicks)+(50*getCantUsuarios());
        return total;
    }
    
    
    
    public void registrarTorneoAmateur(int cantClicks){
        this.cantClicks += cantClicks;
    }
    
    
}
