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
public class Triangulo extends Figura{
    private int lado1;
    private int lado2;
    private int lado3;
    
    public Triangulo (String CR, String CL, int unLado1, int unLado2, int unLado3){
            super(CR,CL);
            lado1 = unLado1;
            lado2 = unLado2;
            lado3 = unLado3;
    }
    
    public String toString(){
        String aux = super.toString();
        aux += "Lado 1: "+lado1+" Lado 2: "+lado2+" Lado 3: "+lado3;
        return aux;
    }

    public int getLado1() {
        return lado1;
    }

    public int getLado2() {
        return lado2;
    }

    public int getLado3() {
        return lado3;
    }
    
    public double calcularPerimetro(){
        return(getLado1()+getLado2()+getLado3());
    }
    
    public double calcularArea(){
        return 0;
    }
    
    
}
