CREATE TABLE client (
    id_client INT AUTO_INCREMENT PRIMARY KEY,       -- Clé primaire auto-incrémentée
    nif VARCHAR(20) UNIQUE,                     -- Numéro d'identification fiscale unique
    nis VARCHAR(20) UNIQUE NOT NULL,                 -- Numéro d'identification sociale unique
    ice VARCHAR(50) UNIQUE,                          -- Identifiant commun d'entrprise
    nom VARCHAR(100) NOT NULL,                       -- Nom du client, ne peut pas être NULL
    prenom VARCHAR(100),                             -- Prénom du client, peut être NULL
    telephone VARCHAR(50) UNIQUE,                    -- Téléphone unique du client
    email VARCHAR(255),                              -- Email du client (peut être NULL)
    adresse VARCHAR(255) NOT NULL                    -- Adresse du client (ne peut pas être NULL)
);