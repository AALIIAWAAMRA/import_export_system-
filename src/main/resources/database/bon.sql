CREATE TABLE bon (
    id_bon INT AUTO_INCREMENT PRIMARY KEY,             -- Identifiant unique du bon
    date_bon DATE DEFAULT CURRENT_DATE NOT NULL,       -- Date du bon (automatique, sans l'heure)
    details TEXT,                                      -- Détails supplémentaires concernant le bon (optionnel)
    id_typebon INT NULL,                                -- Clé étrangère vers la table Type_bon
    CONSTRAINT fk_typebon FOREIGN KEY (id_typebon)
        REFERENCES type_bon(id_typebon) ON DELETE SET NULL
);