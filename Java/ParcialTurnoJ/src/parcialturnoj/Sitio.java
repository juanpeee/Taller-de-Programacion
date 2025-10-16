/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parcialturnoj;

/**
 *
 * @author juanp
 */
public abstract class Sitio {
    private String nombre;
    private String direccionWeb;
    private int cantUsuarios;
    
    public Sitio(String nombreSitio,String unaDireccionWeb){
            nombre = nombreSitio;
            direccionWeb = unaDireccionWeb;
            cantUsuarios =0;
        }

    public int getCantUsuarios() {
        return cantUsuarios;
    }
    
    public String getNombre(){
        return nombre;
    }
    
    public String getDireccionWeb(){
        return direccionWeb;
    }
    
    public void setCantUsuariosReg(int A){
        this.cantUsuarios =A;
    }
    
    public abstract int cotizarSitio();
    
    public String toString(){
        String aux;
        aux ="Nombre: "+getNombre()+", direccion web: "+getDireccionWeb()+", cantidad de usuarios: "+getCantUsuarios()+", cotizacion comercial del sitio: "+this.cotizarSitio();
        return aux;
    }
    
}
