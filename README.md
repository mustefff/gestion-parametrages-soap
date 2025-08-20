# Gestion des Paramètres - Projet SOAP Multi-Modules

## Table des Matières
- [Vue d'ensemble](#vue-densemble)
- [Architecture du Projet](#architecture-du-projet)
- [Technologies Utilisées](#technologies-utilisées)
- [Structure du Projet](#structure-du-projet)
- [Installation et Démarrage](#installation-et-démarrage)
- [Services SOAP Disponibles](#services-soap-disponibles)
- [Accès aux Services](#accès-aux-services)
- [Base de Données](#base-de-données)
- [Configuration Docker](#configuration-docker)
- [Diagramme de Classes](#diagramme-de-classes)
- [Tests et Validation](#tests-et-validation)
- [Dépannage](#dépannage)


---

## Vue d'ensemble

Ce projet implémente un système de gestion des paramètres utilisant les services web SOAP avec une architecture multi-modules Maven. Il gère deux entités principales : Sectors et Levels avec une relation 1-N.

### Fonctionnalités Principales
- Services SOAP pour la gestion des Secteurs et Niveaux
- Architecture multi-modules Maven (métier + SOAP)
- Déploiement Docker avec Tomcat et MySQL
- Persistence JPA/Hibernate avec base MySQL
- Interface Web d'accueil avec liens vers les WSDL

---

## Architecture du Projet

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Client SOAP   │───▶│  Services SOAP  │───▶│  Couche Métier  │
│  (SoapUI, etc.) │    │   (JAX-WS)      │    │   (Entités)     │
└─────────────────┘    └─────────────────┘    └─────────────────┘
                                │                       │
                                ▼                       ▼
                       ┌─────────────────┐    ┌─────────────────┐
                       │   Tomcat 9      │    │ Base MySQL 8.0  │
                       │   (Port 8081)   │    │   (Port 3307)   │
                       └─────────────────┘    └─────────────────┘
```

### Modules
1. **Module Métier** (`metier/`) : Entités JPA et logique métier
2. **Module SOAP** (`soap/`) : Services web et configuration web
3. **Module Docker** (`docker-m1gl/`) : Configuration de déploiement

---

## Technologies Utilisées

| Technologie | Version | Rôle |
|-------------|---------|------|
| **Java** | 11 | Langage principal |
| **Maven** | 3.x | Gestion des dépendances et build |
| **JAX-WS** | 2.3.3 | Services web SOAP |
| **Hibernate** | 5.6.15.Final | ORM et persistence |
| **MySQL** | 8.0 | Base de données |
| **Tomcat** | 9 | Serveur d'applications |
| **Docker** | Latest | Conteneurisation |
| **Docker Compose** | Latest | Orchestration des services |

---

## Structure du Projet

```
gestion-parametrages-soap-v2/
├── README.md                     ← Ce fichier
├── pom.xml                       ← POM parent (orchestrateur)
├── docker-compose.yml            ← Configuration Docker Compose
│
├── metier/                       ← MODULE MÉTIER
│   ├── pom.xml                   ← Configuration Maven du module
│   └── src/main/java/com/gestionparametrages/metier/
│       ├── Sector.java           ← Entité Secteur
│       ├── Levels.java           ← Entité Niveau
│       └── Classes.java          ← Entité Classes (legacy)
│
├── soap/                         ← MODULE SOAP
│   ├── pom.xml                   ← Configuration Maven du module
│   ├── src/main/java/com/gestionparametrages/soap/
│   │   ├── SectorWebService.java      ← Interface service Secteur
│   │   ├── SectorWebServiceImpl.java  ← Implémentation service Secteur
│   │   ├── LevelsWebService.java      ← Interface service Niveau
│   │   └── LevelsWebServiceImpl.java  ← Implémentation service Niveau
│   ├── src/main/webapp/WEB-INF/
│   │   ├── web.xml               ← Configuration web
│   │   └── sun-jaxws.xml         ← Configuration JAX-WS
│   ├── src/main/resources/META-INF/
│   │   └── persistence.xml       ← Configuration JPA
│   └── src/main/webapp/
│       └── index.jsp             ← Page d'accueil
│
└── docker-m1gl/                  ← MODULE DOCKER
    ├── Dockerfile                ← Image Tomcat personnalisée
    ├── context.xml               ← Configuration DataSource
    └── init-db.sql               ← Script d'initialisation DB
```

---

## Installation et Démarrage

### Prérequis
- **Java 11** ou supérieur
- **Maven 3.6+**
- **Docker** et **Docker Compose**
- **Git** (pour cloner le projet)

### Étapes d'Installation

#### 1. Cloner le Projet
```bash
git clone <url-du-projet>
cd gestion-parametrages-soap-v2
```

#### 2. Compiler le Projet
```bash
# Compilation de tous les modules
mvn clean compile

# Packaging complet (génère les JAR et WAR)
mvn clean package
```

#### 3. Démarrer avec Docker
```bash
# Arrêter les conteneurs existants (si nécessaire)
docker-compose down

# Construire et démarrer les services
docker-compose up --build -d

# Vérifier le statut des conteneurs
docker-compose ps
```

#### 4. Vérifier le Déploiement
```bash
# Vérifier les logs Tomcat
docker logs parametrages-tomcat-v2

# Vérifier les logs MySQL
docker logs parametrages-mysql-v2
```

### Temps de Démarrage
- **Compilation Maven** : ~30 secondes
- **Build Docker** : ~2 minutes (première fois)
- **Démarrage des services** : ~1 minute

---

## Services SOAP Disponibles

### Service Secteur (`SectorWebService`)

| Opération | Description | Paramètres | Retour |
|-----------|-------------|------------|--------|
| `createSector` | Crée un nouveau secteur | `name` (String) | Secteur créé |
| `indexSectors` | Liste tous les secteurs | Aucun | Liste des secteurs |
| `deleteSector` | Supprime un secteur | `id` (Long) | Booléen de succès |

### Service Niveau (`LevelsWebService`)

| Opération | Description | Paramètres | Retour |
|-----------|-------------|------------|--------|
| `indexLevels` | Liste tous les niveaux | Aucun | Liste des niveaux |
| `deleteLevel` | Supprime un niveau | `id` (Long) | Booléen de succès |

> **Note** : L'opération `createLevel` a été désactivée en raison de limitations JAX-WS/JAXB.

---

## Accès aux Services

### Page d'Accueil
```
http://localhost:8081
```
Interface web listant tous les services disponibles avec leurs opérations.

### WSDL des Services

#### Service Secteur
```
http://localhost:8081/services/SectorService?wsdl
```

#### Service Niveau
```
http://localhost:8081/services/LevelsService?wsdl
```

### Configuration des Ports

| Service | Port Interne (Docker) | Port Externe (Host) |
|---------|----------------------|---------------------|
| **Tomcat** | 8080 | 8081 |
| **MySQL** | 3306 | 3307 |

---

## Base de Données

### Schéma de Base

```sql
-- Table des secteurs
CREATE TABLE sectors (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

-- Table des niveaux
CREATE TABLE levels (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    level_name VARCHAR(255) NOT NULL,
    description TEXT,
    sector_id BIGINT,
    FOREIGN KEY (sector_id) REFERENCES sectors(id)
);
```

### Données de Test

Le script `docker-m1gl/init-db.sql` insère automatiquement :
- **3 secteurs** : Informatique, Finance, Marketing
- **6 niveaux** : 2 niveaux par secteur

### Connexion à la Base

| Paramètre | Valeur |
|-----------|--------|
| **Host** | localhost |
| **Port** | 3307 |
| **Database** | gestion_parametrages |
| **Username** | root |
| **Password** | rootpassword |

---

## Configuration Docker

### Services Docker Compose

```yaml
services:
  # Base de données MySQL
  parametrages-mysql:
    image: mysql:8.0
    ports: ["3307:3306"]
    
  # Serveur Tomcat avec application
  parametrages-tomcat:
    build: 
      context: .
      dockerfile: docker-m1gl/Dockerfile
    ports: ["8081:8080"]
```

### Commandes Docker Utiles

```bash
# Voir les logs en temps réel
docker-compose logs -f

# Redémarrer un service spécifique
docker-compose restart parametrages-tomcat

# Accéder au conteneur MySQL
docker exec -it parametrages-mysql-v2 mysql -u root -p

# Nettoyer complètement
docker-compose down -v
docker system prune -f
```

---

## Diagramme de Classes

```
┌─────────────────┐         ┌─────────────────┐
│     Sector      │1      N │     Levels      │
├─────────────────┤◄────────┤─────────────────┤
│ - id: Long      │         │ - id: Long      │
│ - name: String  │         │ - levelName: String │
├─────────────────┤         │ - description: String │
│ + getId()       │         │ - sector: Sector │
│ + getName()     │         ├─────────────────┤
│ + setName()     │         │ + getId()       │
│ + getLevels()   │         │ + getLevelName()│
│ + addLevel()    │         │ + getDescription() │
└─────────────────┘         │ + getSector()   │
                            └─────────────────┘
```

### Relations

- **Un Secteur** peut avoir **plusieurs Niveaux** (1:N)
- **Un Niveau** appartient à **un seul Secteur** (N:1)

---

## Tests et Validation

### Vérification du Déploiement

1. **Vérifier la compilation** :
   ```bash
   mvn clean package
   # Doit afficher "BUILD SUCCESS"
   ```

2. **Vérifier les conteneurs** :
   ```bash
   docker-compose ps
   # Les deux services doivent être "Up"
   ```

3. **Tester l'accès web** :
   ```bash
   curl http://localhost:8081
   # Doit retourner la page HTML
   ```

4. **Tester les WSDL** :
   ```bash
   curl http://localhost:8081/services/SectorService?wsdl
   curl http://localhost:8081/services/LevelsService?wsdl
   ```

### Test avec SoapUI

1. **Créer un nouveau projet SOAP** dans SoapUI
2. **Importer les WSDL** :
   - `http://localhost:8081/services/SectorService?wsdl`
   - `http://localhost:8081/services/LevelsService?wsdl`
3. **Tester les opérations** disponibles

### Exemple de Requête SOAP

```xml
<!-- Créer un secteur -->
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <ns:createSector xmlns:ns="http://soap.gestionparametrages.com/">
      <name>Nouveau Secteur</name>
    </ns:createSector>
  </soap:Body>
</soap:Envelope>
```

---

## Dépannage

### Problèmes Courants

#### Port déjà utilisé
```bash
Error: bind: address already in use
```
**Solution** : Modifier les ports dans `docker-compose.yml` ou arrêter les services conflictuels.

#### Erreur de compilation Maven
```bash
[ERROR] Failed to execute goal
```
**Solution** : Vérifier Java 11 et nettoyer le cache Maven :
```bash
mvn clean
rm -rf ~/.m2/repository/com/gestionparametrages
mvn compile
```

#### Erreur de connexion base de données
```bash
Communications link failure
```
**Solution** : Attendre que MySQL soit complètement démarré :
```bash
docker-compose logs parametrages-mysql
# Attendre "ready for connections"
```

#### Services SOAP non accessibles
**Vérifications** :
1. Tomcat est-il démarré ? `docker logs parametrages-tomcat-v2`
2. Le WAR est-il déployé ? Chercher "Deployment of ... has finished"
3. Les services sont-ils initialisés ? Chercher "JAX-WS servlet initializing"

### Commandes de Debug

```bash
# Vérifier l'état des conteneurs
docker-compose ps

# Voir tous les logs
docker-compose logs

# Redémarrer complètement
docker-compose down && docker-compose up --build

# Vérifier les processus Java dans Tomcat
docker exec parametrages-tomcat-v2 jps -l

# Tester la connectivité réseau
docker exec parametrages-tomcat-v2 ping parametrages-mysql
```

---

