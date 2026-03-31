-- Ludothèque — Base de données
-- Projet Tech Mobile 2025-2026

CREATE DATABASE IF NOT EXISTS ludotheque CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ludotheque;

-- Table site
CREATE TABLE site (
    idSite      INT AUTO_INCREMENT PRIMARY KEY,
    nom         VARCHAR(100) NOT NULL,
    adresse     VARCHAR(200),
    code_postal VARCHAR(10),
    localite    VARCHAR(100),
    photo       VARCHAR(255)
);

-- Table local
CREATE TABLE local (
    idLocal   INT AUTO_INCREMENT PRIMARY KEY,
    nom       VARCHAR(100) NOT NULL,
    infoLocal TEXT,
    idSite    INT NOT NULL,
    photo     VARCHAR(255),
    date      DATE,
    FOREIGN KEY (idSite) REFERENCES site(idSite) ON DELETE CASCADE
);

-- Table rangement
CREATE TABLE rangement (
    idRangement   INT AUTO_INCREMENT PRIMARY KEY,
    nom           VARCHAR(100) NOT NULL,
    infoRangement TEXT,
    idLocal       INT NOT NULL,
    photo         VARCHAR(255),
    FOREIGN KEY (idLocal) REFERENCES local(idLocal) ON DELETE CASCADE
);

-- Table niveau
CREATE TABLE niveau (
    idNiveau    INT AUTO_INCREMENT PRIMARY KEY,
    nom         VARCHAR(100) NOT NULL,
    infoNiveau  TEXT,
    idRangement INT NOT NULL,
    date        DATE,
    photo       VARCHAR(255),
    FOREIGN KEY (idRangement) REFERENCES rangement(idRangement) ON DELETE CASCADE
);

-- Table categorie
CREATE TABLE categorie (
    idCategorie INT AUTO_INCREMENT PRIMARY KEY,
    nom         VARCHAR(100) NOT NULL,
    infoPlus    TEXT
);

-- Table statut (référence pour l'état d'un objet)
CREATE TABLE statut (
    idStatut INT AUTO_INCREMENT PRIMARY KEY,
    libelle  VARCHAR(50) NOT NULL
);

-- Table utilisateur
CREATE TABLE utilisateur (
    idUtilisateur INT AUTO_INCREMENT PRIMARY KEY,
    nom           VARCHAR(100) NOT NULL,
    prenom        VARCHAR(100) NOT NULL,
    role          ENUM('admin', 'owner', 'user') NOT NULL DEFAULT 'user',
    login         VARCHAR(100) NOT NULL UNIQUE,
    mdp           VARCHAR(255) NOT NULL
);

-- Table objet (jeu de société)
CREATE TABLE objet (
    idObjet       INT AUTO_INCREMENT PRIMARY KEY,
    nom           VARCHAR(150) NOT NULL,
    infoRangement TEXT,
    photo         VARCHAR(255),
    idCategorie   INT,
    idNiveau      INT,
    infoPlus      TEXT,
    date          DATE,
    idUtilisateur INT,
    idStatut      INT,
    FOREIGN KEY (idCategorie)   REFERENCES categorie(idCategorie)     ON DELETE SET NULL,
    FOREIGN KEY (idNiveau)      REFERENCES niveau(idNiveau)           ON DELETE SET NULL,
    FOREIGN KEY (idUtilisateur) REFERENCES utilisateur(idUtilisateur) ON DELETE SET NULL,
    FOREIGN KEY (idStatut)      REFERENCES statut(idStatut)           ON DELETE SET NULL
);

-- Table emprunt (relation N:N entre utilisateur et objet)
CREATE TABLE emprunt (
    idEmprunt     INT AUTO_INCREMENT PRIMARY KEY,
    idObjet       INT NOT NULL,
    idUtilisateur INT NOT NULL,
    dateEmprunt   DATE NOT NULL,
    dateRetour    DATE,
    FOREIGN KEY (idObjet)       REFERENCES objet(idObjet)             ON DELETE CASCADE,
    FOREIGN KEY (idUtilisateur) REFERENCES utilisateur(idUtilisateur) ON DELETE CASCADE
);

-- Données de test : statuts
INSERT INTO statut (libelle) VALUES
    ('Disponible'),
    ('Prêté'),
    ('Hors service'),
    ('En réparation'),
    ('Incomplet');

-- Données de test : catégories
INSERT INTO categorie (nom, infoPlus) VALUES
    ('Stratégie',  'Jeux de réflexion et planification'),
    ('Famille',    'Jeux accessibles à tous les âges'),
    ('Coopératif', 'Joueurs contre le jeu'),
    ('Ambiance',   'Jeux de fête et animation'),
    ('Complexe',   'Jeux expert, longue durée');

-- Données de test : utilisateurs (mdp = "password")
INSERT INTO utilisateur (nom, prenom, role, login, mdp) VALUES
    ('Admin',  'Super',  'admin', 'admin',  '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
    ('Dupont', 'Thomas', 'owner', 'thomas', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
    ('Martin', 'Julie',  'user',  'julie',  '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi');

-- Données de test : site
INSERT INTO site (nom, adresse, code_postal, localite) VALUES
    ('Maison principale', '12 rue des Jeux', '1000', 'Bruxelles');

-- Données de test : locaux
INSERT INTO local (nom, infoLocal, idSite, date) VALUES
    ('Salon', 'Pièce principale au rez-de-chaussée', 1, '2024-01-01'),
    ('Cave',  'Stockage supplémentaire',              1, '2024-01-01');

-- Données de test : rangements
INSERT INTO rangement (nom, infoRangement, idLocal) VALUES
    ('Étagère principale', 'Grande étagère murale du salon', 1),
    ('Meuble TV',          'Compartiments sous la télé',     1),
    ('Étagère cave',       'Étagère en métal dans la cave',  2);

-- Données de test : niveaux
INSERT INTO niveau (nom, infoNiveau, idRangement, date) VALUES
    ('Niveau 1', 'Tablette du haut',   1, '2024-01-01'),
    ('Niveau 2', 'Tablette du milieu', 1, '2024-01-01'),
    ('Niveau 3', 'Tablette du bas',    1, '2024-01-01'),
    ('Tiroir 1', 'Tiroir gauche',      2, '2024-01-01');

-- Données de test : objets (jeux de société)
INSERT INTO objet (nom, infoPlus, idCategorie, idNiveau, idUtilisateur, idStatut, date) VALUES
    ('Catan',            '3-4 joueurs, 60-120 min',  1, 1, 2, 1, '2022-12-01'),
    ('Pandemic',         '2-4 joueurs, 45-60 min',   3, 1, 2, 1, '2021-06-15'),
    ('Uno',              '2-10 joueurs, 15-30 min',  2, 2, 2, 1, '2020-03-10'),
    ('Cluedo',           '2-6 joueurs, 45-75 min',   2, 2, 2, 1, '2020-05-20'),
    ('Terraforming Mars','1-5 joueurs, 120-180 min', 5, 3, 2, 1, '2023-11-05'),
    ('Codenames',        '2-8+ joueurs, 15 min',     4, 4, 2, 2, '2021-09-01');
