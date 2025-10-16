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
public class SitioProfesional extends Sitio{
    private Torneo[] torneos;
    private int dimL;
    private int dimF;
    
    public SitioProfesional(String nombreSitio, String unaDireccionWeb,int maxTorneos){
        super(nombreSitio,unaDireccionWeb);
        dimF = maxTorneos;
        torneos =new Torneo[dimF];
        dimL =0;
    }
    
    public boolean registrarTorneoProfesional(Torneo T){
        if (dimL<dimF){
            torneos[dimL]=T;
            dimL++;
            return true;
        }
        else
            return false;
    }
    
    public int cotizarSitio(){
        int total;
        total = (1000*dimL);
        int i;
        for (i=0 ; i<dimL ; i++)
            total += torneos[i].recaudado();
        return total;
    }
    
    
}
