CREATE TABLE transition_client (
    id_transition INT AUTO_INCREMENT PRIMARY KEY,    -- Clé primaire auto-incrémentée
    date_transition DATE DEFAULT CURRENT_DATE NOT NULL,
    id_client INT NOT NULL,
    id_commande INT NOT NULL,
    id_chauffeur INT NULL,
    id_camion INT NULL,
    id_paiement INT NULL,
    id_rapport INT NULL,
    CONSTRAINT unique_client_commande UNIQUE (id_client, id_commande),
    CONSTRAINT fk_client_id FOREIGN KEY (id_client)
        REFERENCES client(id_client) ON DELETE CASCADE,
    CONSTRAINT fk_commande_id FOREIGN KEY (id_commande)
        REFERENCES commande(id_commande) ON DELETE CASCADE,
    CONSTRAINT fk_chauffeur_id FOREIGN KEY (id_chauffeur)
        REFERENCES chauffeur(id_chauffeur) ON DELETE SET NULL,
    CONSTRAINT fk_camion_id FOREIGN KEY (id_camion)
        REFERENCES camion(id_camion) ON DELETE SET NULL,
    CONSTRAINT fk_paiement_id FOREIGN KEY (id_paiement)
        REFERENCES paiement(id_paiement) ON DELETE SET NULL,
    CONSTRAINT fk_rapport_id FOREIGN KEY (id_rapport)
        REFERENCES rapport(id_rapport) ON DELETE SET NULL
);