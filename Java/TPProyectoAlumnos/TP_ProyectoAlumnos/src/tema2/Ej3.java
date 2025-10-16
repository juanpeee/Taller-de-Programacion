/*
3- Se realizará un casting para un programa de TV. El casting durará a lo sumo 5 días y en
cada día se entrevistarán a 8 personas en distinto turno.

a) Simular el proceso de inscripción de personas al casting. A cada persona se le pide
nombre, DNI y edad y se la debe asignar en un día y turno de la siguiente manera: las
personas primero completan el primer día en turnos sucesivos, luego el segundo día y así
siguiendo. La inscripción finaliza al llegar una persona con nombre “ZZZ” o al cubrirse los
40 cupos de casting.
Una vez finalizada la inscripción:

b) Informar para cada día y turno asignado, el nombre de la persona a entrevistar.
NOTA: utilizar la clase Persona. Pensar en la estructura de datos a utilizar. Para comparar
Strings use el método equals.
 */
package tema2;

import PaqueteLectura.Lector;

/**
 *
 * @author juanp
 */
public class Ej3 {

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
