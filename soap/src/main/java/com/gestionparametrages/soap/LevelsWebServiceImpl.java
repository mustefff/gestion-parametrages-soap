package com.gestionparametrages.soap;

import com.gestionparametrages.metier.Levels;
import com.gestionparametrages.metier.Sector;
import javax.jws.WebService;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import java.util.List;

@WebService(endpointInterface = "com.gestionparametrages.soap.LevelsWebService")
public class LevelsWebServiceImpl implements LevelsWebService {
    
    private EntityManagerFactory emf = Persistence.createEntityManagerFactory("gestionParametragesPU");
    
    // Méthode create supprimée - cause des problèmes JAX-WS/JAXB
    
    @Override
    public List<Levels> index() {
        EntityManager em = emf.createEntityManager();
        
        try {
            return em.createQuery("SELECT l FROM Levels l", Levels.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }
    
    @Override
    public boolean delete(Long id) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        
        try {
            tx.begin();
            Levels level = em.find(Levels.class, id);
            if (level != null) {
                em.remove(level);
                tx.commit();
                return true;
            }
            tx.rollback();
            return false;
        } catch (Exception e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            return false;
        } finally {
            em.close();
        }
    }
}
