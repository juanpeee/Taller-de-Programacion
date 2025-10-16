/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcialprueba;
import PaqueteLectura.Lector;
/**
 *
 * @author juanp
 */
public class ParcialPrueba {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        // Empresa(String nombreEmpresa,String unaDireccion, Director infoDirector,int cantSucursales){
        System.out.println("Ingrese el nom de la empresa");
        String nombreEmpresa = Lector.leerString();
        System.out.println("Ingrese la direccion de la empresa");
        String unaDireccion = Lector.leerString();
        System.out.println("Ingrese la cantidad de sucursales");
        int cantSucursales = Lector.leerInt();
        
        System.out.println("Ingrese el nombre del director:");
        String nombreDirector = Lector.leerString();
        System.out.println("Ingrese DNI del director");
        int DniDirector = Lector.leerInt();
        System.out.println("Ingrese año de ingreso del director");
        int añoIngreso = Lector.leerInt();
        System.out.println("Ingrese sueldo del director");
        double sueldoDir = Lector.leerDouble();
        System.out.println("Ingrese monto viaticos del director");
        double montoViaticos = Lector.leerDouble();
        
        Director D = new Director(nombreDirector,DniDirector,añoIngreso,sueldoDir,montoViaticos);
        Empresa nuevaEmpresa =new Empresa(nombreEmpresa,unaDireccion,D,cantSucursales);
        
        System.out.println(nuevaEmpresa.sueldoDirectorToString());
    }
    
}
