CREATE TABLE livraison (
    id_livraison INT AUTO_INCREMENT PRIMARY KEY,       -- Clé primaire auto-incrémentée
    id_client INT NOT NULL,
    id_chauffeur INT NULL,
    id_bon INT NULL,
    date_livraison DATE DEFAULT CURRENT_DATE NOT NULL,
    CONSTRAINT fk_livraison_client FOREIGN KEY (id_client)
        REFERENCES client(id_client) ON DELETE CASCADE,
    CONSTRAINT fk_livraison_chauffeur FOREIGN KEY (id_chauffeur)
        REFERENCES chauffeur(id_chauffeur) ON DELETE SET NULL,
    CONSTRAINT fk_livraison_bon FOREIGN KEY (id_bon)
        REFERENCES bon(id_bon) ON DELETE SET NULL
);