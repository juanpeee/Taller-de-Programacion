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
public class ParcialPruebaM {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        // TODO code application logic here
        Minibus M1,M2;
        M1= new Minibus("AB123CD",20);
        M2= new Minibus("AB456CD",28);
        
        Viaje nuevoViaje;
        nuevoViaje = new Viaje("InstitutoModelo","12/12/12","Calamuchita", M1,M2);
        
        //    public Alumno (String nombre,int unDNI, int unaPolizaSeguro, String unaObraSocial){
        Alumno A,B,C,D,F,G,H;
        A = new Alumno("Juan",47472062,12345,"IPROSS");
        B = new Alumno("Pedro",47472044,123456,"IPROSS");
        C = new Alumno("Rivero",47472055,123457,"IPROSS");
        D = new Alumno("Sexo",47472066,123458,"IPROSS");
        F = new Alumno("AAAA",47472077,123459,"IPROSS");
        G = new Alumno("Pastas",47472088,1234510,"IPROSS");
        H = new Alumno("Cactus",47472099,1234511,"IPROSS");
        
        nuevoViaje.agregarAlumnos(A);
        nuevoViaje.agregarAlumnos(B);
        nuevoViaje.agregarAlumnos(C);
        nuevoViaje.agregarAlumnos(D);
        nuevoViaje.agregarAlumnos(G);
        nuevoViaje.agregarAlumnos(F);
        nuevoViaje.agregarAlumnos(H);
        nuevoViaje.agregarAlumnos(A);
        nuevoViaje.agregarAlumnos(A);
        nuevoViaje.agregarAlumnos(A);
        
        System.out.println(nuevoViaje.toString());
        
    }
    
}
