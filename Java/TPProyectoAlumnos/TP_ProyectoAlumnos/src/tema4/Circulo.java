/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema4;

/**
 *
 * @author juanp
 */
public class Circulo extends Figura {
    int radio;
    
    public Circulo(String colorRelleno, String colorLinea,int unRadio){
        super(colorRelleno,colorLinea);
        this.radio = unRadio;
    }

    public int getRadio() {
        return radio;
    }
    
    
    
    
    public String toString(){
        String aux = super.toString();
        aux += " El radio del circulo es: "+ getRadio();
        return aux;
    }
    
    public double calcularArea(){
        return 0;
    }
    public double calcularPerimetro(){
        return 0;
    }
}
