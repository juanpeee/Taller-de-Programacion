/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcialpruebao;

/**
 *
 * @author juanp
 */
public class Alumno{
    private String nombre;
    private int cantTareas;
    private int sumaTotalNotas;
    
    public Alumno(String unNombre){
        nombre = unNombre;
        cantTareas = 0;
        sumaTotalNotas = 0;
    }
    
    public void sumaNota(int nota){
        this.cantTareas++;
        this.sumaTotalNotas += nota;
    }
    
    public String toString(){
        String aux ="Nombre del alumno: "+this.nombre+", cantidad de tareas: "+this.cantTareas+", suma total de notas: "+sumaTotalNotas;
        return aux;
    }
}
