/*
4- Sobre un nuevo programa, modifique el ejercicio anterior para considerar que:
a) Durante el proceso de inscripción se pida a cada persona sus datos (nombre, DNI, edad)
y el día en que se quiere presentar al casting. La persona debe ser inscripta en ese día, en el
siguiente turno disponible. En caso de no existir un turno en ese día, informe la situación.
La inscripción finaliza al llegar una persona con nombre “ZZZ” o al cubrirse los 40 cupos
de casting.
Una vez finalizada la inscripción:
b) Informar para cada día: la cantidad de inscriptos al casting ese día y el nombre de la
persona a entrevistar en cada turno asignado
 */
package tema2;

import PaqueteLectura.Lector;

/**
 *
 * @author juanp
 */
public class Ej4 {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        // TODO code application logic here
        Persona [][] matriz = new Persona [5][8];
        int dia = 0;
        int turno = 0;
        int unaEdad; int unDNI;
        String unNombre;
        int total =0;
        Persona p;
        
        System.out.println("Ingrese un nombre");
        unNombre = Lector.leerString();
        
        while ((total != 40) & (!unNombre.equals("ZZZ"))){
            System.out.println("Ingrese un DNI");
            unDNI = Lector.leerInt();
            System.out.println("Ingrese una edad");
            unaEdad = Lector.leerInt();
            
            p = new Persona(unNombre,unDNI,unaEdad);
            
            matriz[dia][turno]= p;
            total++;
            turno++;
            if (turno == 8){
                turno =0;
                dia++;
            }
            
            if (total <40){
                System.out.println("Ingrese un nombre");
                unNombre = Lector.leerString();
            
            }
     
        
        }
    //PUNTO B
    int i;int j;
    System.out.println("Nombre de las personas que ingresaron: ");
    for (i=0;i<5;i++)
        for (j=0;j<8;j++)
            if (matriz[i][j] != null)
                System.out.println(matriz[i][j].getNombre());
    
    
    
    
    }
    
}
