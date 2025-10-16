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
public class ParcialTurnoJ {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        // TODO code application logic here
        SitioAmateur s1 = new SitioAmateur("Ajedrez para novatos 1° edicion", "AjedrezParaNovatosPrimeraEdicion.com.ar");
        
        SitioProfesional s2 = new SitioProfesional("Torneo profesional de ajedrez 5° edicion", "TorneoProfesionalBaires.com.ar", 4);
        
        Torneo t1 = new Torneo("Torneo ronda juvenil", "15/1/25", 5000, 15000);
        Torneo t2 = new Torneo("Torneo nacional", "19/9/25", 50000, 15000);
        Torneo t3 = new Torneo("Torneo recreativo", "5/10/25", 15000, 115000);
        Torneo t4 = new Torneo("Torneo ronda profesionales categoria Al", "2/5/25", 3450, 45678);
 
        
        s1.registrarTorneoAmateur(56);
        s1.registrarTorneoAmateur(100);
        s1.registrarTorneoAmateur(64);
        s1.cotizarSitio();
        
        s2.registrarTorneoProfesional(t1);
        s2.registrarTorneoProfesional(t2);
        s2.registrarTorneoProfesional(t3);
        s2.registrarTorneoProfesional(t4);
        s2.cotizarSitio();
        
        s1.setCantUsuariosReg(3400);
        s2.setCantUsuariosReg(2456);
        
        System.out.println("=== INFORMACION DEL PRIMER SITIO WEB ===");
        System.out.println(s1.toString());
        
        System.out.println("\n === INFORMACION DEL SEGUNDO SITIO WEB ===");
        System.out.println(s2.toString());
    }
    
}

 
