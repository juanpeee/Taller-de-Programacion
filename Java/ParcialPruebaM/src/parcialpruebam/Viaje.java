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
public class Viaje {
    private String nombreColegio;
    private String fecha;
    private String destino;
    private Minibus minibus1;
    private Minibus minibus2;
    
    public Viaje(String unNombreColegio, String unaFecha, String unDestino, Minibus unMinibus, Minibus otroMinibus){
        nombreColegio = unNombreColegio;
        fecha = unaFecha;
        destino = unDestino;
        minibus1 = unMinibus;
        minibus2 = otroMinibus;
    }
            
    public String agregarAlumnos(Alumno A){
        String aux ="Patente del minibus al que se lo agrego: ";
        if (minibus1.calcularEspacio()>=minibus2.calcularEspacio()){
            minibus1.agregarUnAlumno(A);
            aux += minibus1.getPatente();
            return aux;
        }
        else{
            minibus2.agregarUnAlumno(A);
            aux += minibus2.getPatente();
            return aux;
        }
    }
    
    public void setPolizaSeguro(int unDNI, int unaPolizaDeSeguro){
        int pos = minibus1.buscarAlumno(unDNI);
        if (pos != -1)
            minibus1.modificarPoliza(pos, unDNI);
        else{
            pos = minibus2.buscarAlumno(unDNI);
            minibus2.modificarPoliza(pos, unDNI);
        }
    }
    
    public int cantObraSocial(String unaObraSocial){
        int aux;
        aux = minibus1.cantObraSocial(unaObraSocial) + minibus2.cantObraSocial(unaObraSocial);
        return aux;
    }
    
    public String toString(){
        String aux;
        aux = "VIAJE ESCOLAR: Fecha: "+this.fecha+", Cantidad de alumnos total: "+(minibus1.getDimL()+minibus2.getDimL())+"\n";
        aux += "MINIBUS 1: "+minibus1.toString();
        aux += "MINIBUS 2: "+minibus2.toString();
        return aux;
    }
}
