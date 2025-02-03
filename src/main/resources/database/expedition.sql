CREATE TABLE expedition (
    id_expedition INT AUTO_INCREMENT PRIMARY KEY,      -- Clé primaire auto-incrémentée
    date_expedition DATE DEFAULT CURRENT_DATE,         -- Date de l'expédition, par défaut la date actuelle
    destination VARCHAR(255) NOT NULL,                 -- Destination obligatoire
    etat VARCHAR(100) NOT NULL CHECK (etat IN ('créée', 'confirmée', 'livrée', 'annulée', 'perdue', 'arrivée'))
        -- État de l'expédition
);