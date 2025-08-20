-- Script d'initialisation de la base de données pour Gestion des Paramètrages
-- Création des tables selon le diagramme de classe fourni

-- Création de la table sectors
CREATE TABLE IF NOT EXISTS sectors (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

-- Création de la table levels
CREATE TABLE IF NOT EXISTS levels (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    level_name VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    sector_id BIGINT NOT NULL,
    FOREIGN KEY (sector_id) REFERENCES sectors(id) ON DELETE CASCADE
);

-- Insertion de données de test
INSERT INTO sectors (name) VALUES 
('Informatique'),
('Marketing'),
('Ressources Humaines'),
('Finance');

INSERT INTO levels (level_name, description, sector_id) VALUES 
('Développement Web', 'Formation sur les technologies web modernes', 1),
('Base de données', 'Cours sur la gestion des bases de données', 1),
('Réseaux sociaux', 'Stratégies de marketing digital', 2),
('Communication', 'Techniques de communication efficace', 2),
('Recrutement', 'Processus de recrutement et sélection', 3),
('Formation', 'Gestion de la formation du personnel', 3),
('Comptabilité', 'Principes de comptabilité générale', 4),
('Budget', 'Planification et gestion budgétaire', 4);

-- Affichage des données insérées pour vérification
SELECT 'Secteurs créés:' as info;
SELECT * FROM sectors;

SELECT 'Levels créés:' as info;
SELECT l.id, l.level_name, l.description, s.name as sector_name 
FROM levels l 
JOIN sectors s ON l.sector_id = s.id;
