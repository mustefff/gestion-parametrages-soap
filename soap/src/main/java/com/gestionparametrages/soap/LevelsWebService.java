package com.gestionparametrages.soap;

import com.gestionparametrages.metier.Levels;
import javax.jws.WebMethod;
import javax.jws.WebParam;
import javax.jws.WebResult;
import javax.jws.WebService;
import javax.xml.bind.annotation.XmlSeeAlso;
import java.util.List;

@WebService(name = "LevelsService")
@XmlSeeAlso({com.gestionparametrages.metier.Levels.class})
public interface LevelsWebService {
    
    // Opération create désactivée - cause des problèmes JAX-WS/JAXB
    // Utilisez directement la base de données ou un autre service pour créer des niveaux
    
    /**
     * Récupère tous les niveaux (index)
     * @return La liste de tous les niveaux
     */
    @WebMethod(operationName = "indexLevels")
    @WebResult(name = "result")
    List<Levels> index();
    
    /**
     * Supprime un niveau par son ID
     * @param id L'ID du niveau à supprimer
     * @return true si supprimé avec succès, false sinon
     */
    @WebMethod(operationName = "deleteLevel")
    @WebResult(name = "result")
    boolean delete(@WebParam(name = "id") Long id);
}
