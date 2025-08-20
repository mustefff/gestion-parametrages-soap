package com.gestionparametrages.soap;

import com.gestionparametrages.metier.Sector;
import javax.jws.WebMethod;
import javax.jws.WebParam;
import javax.jws.WebResult;
import javax.jws.WebService;
import java.util.List;

@WebService(name = "SectorService")
public interface SectorWebService {
    
    /**
     * Crée un nouveau secteur
     * @param name Le nom du secteur
     * @return Le secteur créé
     */
    @WebMethod(operationName = "createSector")
    @WebResult(name = "result")//Résultat XML nommé "result"
    Sector create(@WebParam(name = "name") String name);
    
    /**
     * Récupère tous les secteurs (index)
     * @return La liste de tous les secteurs
     */
    @WebMethod(operationName = "indexSectors")
    @WebResult(name = "result")
    List<Sector> index();
    
    /**
     * Supprime un secteur par son ID
     * @param id L'ID du secteur à supprimer
     * @return true si supprimé avec succès, false sinon
     */
    @WebMethod(operationName = "deleteSector")
    @WebResult(name = "result")
    boolean delete(@WebParam(name = "id") Long id);
}
