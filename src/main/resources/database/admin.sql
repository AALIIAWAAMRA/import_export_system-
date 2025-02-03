CREATE TABLE admin (
    id_admin INT PRIMARY KEY AUTO_INCREMENT,
    nom_utilisateur VARCHAR(100) NOT NULL UNIQUE, 
    mot_de_passe VARCHAR(255) NOT NULL,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(255) NOT NULL,
    telephone VARCHAR(50) UNIQUE
);