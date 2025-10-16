
package tema2;

/*

2- Utilizando la clase Persona. Realice un programa que almacene en un vector a lo sumo
15 personas. La información (nombre, DNI, edad) se debe generar aleatoriamente hasta
obtener edad 0. Luego de almacenar la información:
 - Informe la cantidad de personas mayores de 65 años.
 - Muestre la representación de la persona con menor DNI.

 */
import PaqueteLectura.GeneradorAleatorio;
public class Ej2 {
    public static void main(String[] args){
        
        Persona [] vector = new Persona [15];
        int i = 0;
        int dimensionLogica =0;
        Persona p = new Persona(GeneradorAleatorio.generarString(7),GeneradorAleatorio.generarInt(50000000), GeneradorAleatorio.generarInt(80));
        while (((p.getEdad())!= 0)& i<15){
            vector[i] = p;
            p = new Persona(GeneradorAleatorio.generarString(7),GeneradorAleatorio.generarInt(50000000), GeneradorAleatorio.generarInt(80));
            i++;
        }
        
        // - Informe la cantidad de personas mayores de 65 años.
        // - Muestre la representación de la persona con menor DNI.
        int cant = 0;
        int pos = -1;
        int dniMenor = 0;
        for (i=0;i<=dimensionLogica;i++){
            if (vector[i].getEdad()>65)
                cant = cant +1;
            if (vector[i].getDNI()>dniMenor)
                pos = i;
        }
        System.out.println("La cantidad de personas mayores a 65 son: "+cant);
        System.out.println("La persona con menor DNI es: "+ vector[pos].toString());
        
        
            
        
        
    }
}
