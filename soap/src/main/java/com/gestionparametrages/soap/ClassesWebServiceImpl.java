package com.gestionparametrages.soap;

import com.gestionparametrages.metier.Classes;
import com.gestionparametrages.metier.Sector;
import javax.jws.WebService;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import java.util.List;

@WebService(endpointInterface = "com.gestionparametrages.soap.ClassesWebService")
public class ClassesWebServiceImpl implements ClassesWebService {
    
    private EntityManagerFactory emf = Persistence.createEntityManagerFactory("gestionParametragesPU");
    
    @Override
    public Classes create(String className, String description, Long sectorId) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        
        try {
            tx.begin();
            
            // Récupérer le secteur
            Sector sector = em.find(Sector.class, sectorId);
            if (sector == null) {
                throw new RuntimeException("Secteur non trouvé avec l'ID: " + sectorId);
            }
            
            // Créer la classe
            Classes classe = new Classes(className, description);
            classe.setSector(sector);
            em.persist(classe);
            
            tx.commit();
            return classe;
        } catch (Exception e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw new RuntimeException("Erreur lors de la création de la classe", e);
        } finally {
            em.close();
        }
    }
    
    @Override
    public List<Classes> index() {
        EntityManager em = emf.createEntityManager();
        
        try {
            return em.createQuery("SELECT c FROM Classes c", Classes.class)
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
            Classes classe = em.find(Classes.class, id);
            if (classe != null) {
                em.remove(classe);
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
