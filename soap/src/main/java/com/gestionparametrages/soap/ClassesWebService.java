package com.gestionparametrages.soap;

import com.gestionparametrages.metier.Classes;
import javax.jws.WebMethod;
import javax.jws.WebParam;
import javax.jws.WebResult;
import javax.jws.WebService;
import java.util.List;

@WebService(name = "ClassesService")
public interface ClassesWebService {
    
    /**
     * Crée une nouvelle classe
     * @param className Le nom de la classe
     * @param description La description de la classe
     * @param sectorId L'ID du secteur
     * @return La classe créée
     */
    @WebMethod(operationName = "createClass")
    @WebResult(name = "result")
    Classes create(
            @WebParam(name = "name") String className,
            @WebParam(name = "desc") String description,
            @WebParam(name = "sectorId") Long sectorId);
    
    /**
     * Récupère toutes les classes (index)
     * @return La liste de toutes les classes
     */
    @WebMethod(operationName = "indexClasses")
    @WebResult(name = "result")
    List<Classes> index();
    
    /**
     * Supprime une classe par son ID
     * @param id L'ID de la classe à supprimer
     * @return true si supprimée avec succès, false sinon
     */
    @WebMethod(operationName = "deleteClass")
    @WebResult(name = "result")
    boolean delete(@WebParam(name = "id") Long id);
}
