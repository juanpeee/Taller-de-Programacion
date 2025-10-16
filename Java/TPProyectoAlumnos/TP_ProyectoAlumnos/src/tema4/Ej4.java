/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema4;
import PaqueteLectura.Lector;
/**
 *
 * @author Alumno
 */
public class Ej4 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        // TODO 
        System.out.println("Ingrese el nombre de la estacion");
        String unNombre = Lector.leerString();
        System.out.println("Ingrese una Latitud");
        int unaLatitud = Lector.leerInt();
        System.out.println("Ingrese una Longitud");
        int unaLongitud = Lector.leerInt();
        
        System.out.println("Ingrese la cantidad de años que quiera evaluar");
        int cantAños = Lector.leerInt();
        System.out.println("Ingrese a partir de que año(inclusive) quiere evaluar");
        int añoDado = Lector.leerInt();
        
        Sistema prueba1 = new Sistema(unNombre,unaLatitud,unaLongitud,cantAños,añoDado);
        
        System.out.println("Ingrese el mes del q quiera modificar la temperatura");
        int unMes = Lector.leerInt();
        System.out.println("Ingrese el año que quiera modificar la temperatura");
        int unAñoRandom = Lector.leerInt();
        System.out.println("Ingrese la temperatura");
        int temperatura = Lector.leerInt();
        prueba1.setTemperatura(unMes, unAñoRandom, temperatura);
        
        System.out.println("La temperatura del mes "+unMes+", Año: "+unAñoRandom+", es:"+(prueba1.getTemperatura(unMes, unAñoRandom)));
    }
    
}
