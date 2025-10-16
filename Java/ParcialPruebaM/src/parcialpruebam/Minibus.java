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
public class Minibus {
    private String patente;
    private int dimF;
    private int dimL;
    private Alumno []alumnos;
    
    public Minibus(String unaPatente, int maxAlumnos){
        patente = unaPatente;
        dimF = maxAlumnos;
        dimL =0;
        alumnos = new Alumno [maxAlumnos];
    }
    
    public int calcularEspacio(){
        int espacio;
        espacio = dimF-dimL;
        return espacio;
    }
    
    public void agregarUnAlumno(Alumno A){
        alumnos[dimL]=A;
        dimL++;
    }
    
    public int getDimL(){
        return dimL;
    }
    
    public String getPatente(){
        return patente;
    }
    
    public int buscarAlumno(int unDNI){
        int i =0;
        int pos = -1;
        while (i != dimF || pos != -1)
            if (alumnos[i].getDNI() == unDNI)
                pos = i;
            else i++;
        return pos;
    }
    
    public void modificarPoliza(int unaPos, int unaPoliza){
        alumnos[unaPos].setPoliza(unaPoliza);
    }
   
    public int cantObraSocial(String unaObraSocial){
        int i;
        int cant = 0;
        for (i=0 ; i<dimL+1 ; i++)
            if (alumnos[i].getObraSocial() == unaObraSocial)
                cant++;
        return cant;
    }
    
    public String toString(){
        String aux; int i;
        aux = this.patente+"- Cap: "+this.dimL+"\n";
        for (i=0 ; i<dimL ; i++)
            aux += alumnos[i].toString();
        return aux;
    }
}
