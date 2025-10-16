/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcialprueba;

/**
 *
 * @author juanp
 */
public class Empresa {
    private String nombre;
    private String direccion;
    private Director directorEjecutivo;
    private Encargados [] EncargadosPorSucursales;
    private int dimF;
    
    
    public Empresa(String nombreEmpresa,String unaDireccion, Director infoDirector,int cantSucursales){
            nombre = nombreEmpresa;
            direccion = unaDireccion;
            directorEjecutivo = infoDirector;
            EncargadosPorSucursales = new Encargados[cantSucursales];
            dimF = cantSucursales;
    }
    
    
    //PUNTO B.1
    public void asignarEncargado(int numSucursal, Encargados e){
            EncargadosPorSucursales[numSucursal] = e;
    }
    
    //PUNTO B.2
    
    public double sueldoTodosLosEmpleados(){
        double aux;
        aux = this.sueldoDeEncargados()+this.sueldoDirectorEjecutivo();
        return aux;
    }
    
    //PUNTO 3

    public double sueldoDirectorEjecutivo(){
        double sueldoDirector = directorEjecutivo.getSueldo();
        if (directorEjecutivo.getAñoDeIngreso()<2005)
            sueldoDirector = sueldoDirector*1.10;
        sueldoDirector += directorEjecutivo.getMontoViaticos();
        return sueldoDirector;
    }
        //Director
    public String sueldoDirectorToString(){
        String aux;
        aux = "Nombre: "+directorEjecutivo.getNombre()+" ,DNI: "+directorEjecutivo.getDNI()+" ,Sueldo a cobrar: "+this.sueldoDirectorEjecutivo();
        return aux;
    }
    
    public double sueldoDeEncargados(){
        double sueldoEncargados = 0;
        int i;
        double sueldoActual =0;
        for(i=0;i<dimF;i++){
            sueldoActual = EncargadosPorSucursales[i].getSueldo();
            if (EncargadosPorSucursales[i].getAñoDeIngreso()<2005)
                sueldoActual =sueldoActual*1.10;
            sueldoActual +=(1000*EncargadosPorSucursales[i].getCantEmpleados());
            sueldoEncargados += sueldoActual;
            sueldoActual =0;
        }
        return sueldoEncargados;
    }
    //Encargados
    public String sueldoEncargadosToString(){
        String aux ="Encargados= "+"\n"; int i;
        for (i=0;i<dimF;i++)
            aux += "Nombre: "+EncargadosPorSucursales[i].getNombre()+" ,DNI: "+EncargadosPorSucursales[i].getDNI()+" ,Sueldo a cobrar: "+EncargadosPorSucursales[i].getSueldo()+"\n";
        return aux;
    }
    

}
