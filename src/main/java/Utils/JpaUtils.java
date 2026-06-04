package Utils;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class JpaUtils {
    public static EntityManagerFactory emf;
    public static EntityManager getEntityManager(){
     if(emf==null || !emf.isOpen()) {
            emf = Persistence.createEntityManagerFactory("DemoJP");
     }
     return emf.createEntityManager();
    }
    public static void closeEntityManagerFactory(){
        if(emf !=null || emf.isOpen())
            emf.close();
        emf=null;
    }
}
