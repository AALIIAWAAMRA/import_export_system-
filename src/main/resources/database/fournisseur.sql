CREATE TABLE fournisseur (
    id_fournisseur INT AUTO_INCREMENT PRIMARY KEY,       -- Identifiant unique du fournisseur (clé primaire auto-incrémentée)
    nom VARCHAR(100) NOT NULL,                             -- Nom du fournisseur, obligatoire
    prenom VARCHAR(100),                                   -- Prénom du fournisseur, peut être NULL
    telephone VARCHAR(50) UNIQUE,                          -- Numéro de téléphone du fournisseur
    adresse VARCHAR(255) NOT NULL,                         -- Adresse du fournisseur
    email VARCHAR(255)                                     -- Email du fournisseur (peut être NULL)
);