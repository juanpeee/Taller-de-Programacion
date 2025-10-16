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
public abstract class Curso {
    private String nombre;
    private int costo;
    private int fecha;
    private Alumno [] alumnos;
    private int dimF;
    private int dimL;
    
    public Curso (String unNombre, int unCosto, int unaFecha, int cantAlumnos){
        nombre = unNombre;
        costo = unCosto;
        fecha = unaFecha;
        alumnos = new Alumno[cantAlumnos];
        dimF = cantAlumnos;
        dimL =0;
    }
}
