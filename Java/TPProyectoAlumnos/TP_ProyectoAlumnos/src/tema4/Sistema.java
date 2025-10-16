/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package tema4;

import PaqueteLectura.GeneradorAleatorio;

/**
 *
 * @author Alumno
 */
public abstract class Sistema extends Estacion{
        private int [][] promedioM;
        private int añoA;
        private int dimF;
    
        
        public Sistema (String unNombre, int unaLatitud, int unaLongitud, int cantAños, int añoDado){
            super(unNombre,unaLatitud,unaLongitud);
            promedioM = new int [12][cantAños];
            dimF = cantAños;
            añoA = añoDado;
}
        public void InicializarEn0(){
            int i;
            int j;
            for (i=0 ; i<dimF ;i++)
                for (j=0; j<12 ;j++)
                    promedioM[i][j]=0;
        }
        
        public void InicializarTemperaturasAltas(){
            int i;
            int j;
            for (i=0 ; i<dimF ;i++)
                for (j=0; j<12 ;j++)
                    promedioM[i][j]= (99999);
        }
        
        public void setTemperatura(int mes, int unAño, int unaTemperatura){
                promedioM[unAño-añoA][mes] =unaTemperatura;
                        }
        
        public int getTemperatura(int mes, int año){
            int aux;
            aux = (promedioM[año-añoA][mes]);            
            return aux;
        }
        
        public String fechaMasTemperatura(){
            String aux;
            int i;
            int j;
            int mesMax =0;
            int añoMax =0;
            for (i=0 ; i<dimF ;i++)
                for (j=0; j<12 ;j++)
                    if ((promedioM[i][j])>mesMax & (promedioM[i][j])>añoMax){
                        mesMax=j;
                        añoMax=i;
                    }
            aux ="La fecha en la que se registro mayor temperatura es: "+mesMax+"/"+(añoMax+añoA);
            return aux;
        }
        
        
}
