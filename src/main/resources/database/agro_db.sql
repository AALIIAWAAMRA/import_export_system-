-- 1. Créer la base de données agro_db
CREATE DATABASE IF NOT EXISTS agro_db;

-- 2. Sélectionner la base de données à utiliser
USE agro_db;

-- 3. Créer un utilisateur avec un mot de passe si vouz voulez changer votre nom_utilisateur ou mot de passe 'comme vou voulez!'
CREATE USER 'agro_user'@'localhost' IDENTIFIED BY '12345';

-- 4. Attribuer des privilèges à cet utilisateur sur la base de données agro_db
GRANT ALL PRIVILEGES ON agro_db.* TO 'agro_user'@'localhost';

-- 5. Recharger les privilèges
FLUSH PRIVILEGES;

-- 6. Créer la table admin dans la base de données agro_db
CREATE TABLE Admin (
    id_admin INT PRIMARY KEY AUTO_INCREMENT,
    nom_utilisateur VARCHAR(100) NOT NULL UNIQUE, 
    mot_de_passe VARCHAR(150) NOT NULL,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(150) NOT NULL,
    telephone VARCHAR(50) UNIQUE
);

