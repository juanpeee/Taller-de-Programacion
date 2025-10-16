/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcialpruebam;

/**
 *
 * @author juanp
 */
public class Alumno {
    private String nombre;
    private int DNI;
    private int polizaSeguro;
    private String obraSocial;
    
    public Alumno (String nombre,int unDNI, int unaPolizaSeguro, String unaObraSocial){
        this.nombre = nombre;
        DNI = unDNI;
        polizaSeguro = unaPolizaSeguro;
        obraSocial = unaObraSocial;
    }
    
    public int getDNI(){
        return DNI;
    }
    
    public void setPoliza(int unaPoliza){
        polizaSeguro = unaPoliza;
    }
    
    public String getObraSocial(){
        return obraSocial;
    }
    
    public String toString(){
        String aux;
        aux = DNI+"-"+this.nombre+"-"+this.polizaSeguro+"-"+this.obraSocial+"\n";
        return aux;
    }
}
