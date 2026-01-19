-- Création de la base de données sécurisée
CREATE DATABASE IF NOT EXISTS ecommerce_securise_db;
USE ecommerce_securise_db;

-- TP 2 : Création des tables avec contraintes de sécurité

-- Table Utilisateurs
-- Sécurité : email unique, mot de passe prévu pour le hachage
CREATE TABLE Utilisateurs (
    id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    mot_de_passe_hache VARCHAR(255) NOT NULL, 
    date_inscription DATETIME DEFAULT CURRENT_TIMESTAMP,
    est_actif BOOLEAN DEFAULT TRUE
);

-- Table Adresses
-- Sécurité : Liaison forte avec l'utilisateur (Foreign Key)
CREATE TABLE Adresses (
    id_adresse INT AUTO_INCREMENT PRIMARY KEY,
    id_utilisateur INT NOT NULL,
    type_adresse ENUM('facturation', 'livraison') NOT NULL,
    ligne1 VARCHAR(255) NOT NULL,
    ligne2 VARCHAR(255),
    ville VARCHAR(100) NOT NULL,
    code_postal VARCHAR(20) NOT NULL,
    pays VARCHAR(100) NOT NULL,
    FOREIGN KEY (id_utilisateur) REFERENCES Utilisateurs(id_utilisateur)
);

-- TP 4 : Exemple de gestion des droits (DCL)
-- Création d'un utilisateur avec le principe du moindre privilège
-- (A exécuter en tant qu'administrateur)
-- CREATE USER 'app_ecommerce'@'localhost' IDENTIFIED BY 'MotDePasseFort123!';
-- GRANT SELECT, INSERT, UPDATE, DELETE ON ecommerce_securise_db.* TO 'app_ecommerce'@'localhost';
-- FLUSH PRIVILEGES;