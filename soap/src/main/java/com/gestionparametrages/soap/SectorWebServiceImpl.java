package com.gestionparametrages.soap;

import com.gestionparametrages.metier.Sector;
import javax.jws.WebService;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import java.util.List;

@WebService(endpointInterface = "com.gestionparametrages.soap.SectorWebService")
public class SectorWebServiceImpl implements SectorWebService {
    
    private EntityManagerFactory emf = Persistence.createEntityManagerFactory("gestionParametragesPU");
    
    @Override
    public Sector create(String name) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        
        try {
            tx.begin();
            Sector sector = new Sector(name);
            em.persist(sector);
            tx.commit();
            return sector;
        } catch (Exception e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw new RuntimeException("Erreur lors de la création du secteur", e);
        } finally {
            em.close();
        }
    }
    
    @Override
    public List<Sector> index() {
        EntityManager em = emf.createEntityManager();
        
        try {
            return em.createQuery("SELECT s FROM Sector s", Sector.class)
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
            Sector sector = em.find(Sector.class, id);
            if (sector != null) {
                em.remove(sector);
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
