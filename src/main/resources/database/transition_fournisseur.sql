CREATE TABLE transition_fournisseur (
    id_transition INT AUTO_INCREMENT PRIMARY KEY,    -- Clé primaire auto-incrémentée
    date_transition DATE DEFAULT CURRENT_DATE NOT NULL,
    id_fournisseur INT NOT NULL,
    id_commande INT NOT NULL,
    id_chauffeur INT NULL,
    id_camion INT NULL,
    id_paiement INT NULL,
    id_rapport INT NULL,
    id_bon INT NULL,
    CONSTRAINT unique_fournisseur_commande UNIQUE (id_fournisseur, id_commande),
    CONSTRAINT fk_transition_fournisseur_fournisseur FOREIGN KEY (id_fournisseur)
        REFERENCES fournisseur(id_fournisseur) ON DELETE CASCADE,
    CONSTRAINT fk_transition_fournisseur_commande FOREIGN KEY (id_commande)
        REFERENCES commande(id_commande) ON DELETE CASCADE,
    CONSTRAINT fk_transition_fournisseur_chauffeur FOREIGN KEY (id_chauffeur)
        REFERENCES chauffeur(id_chauffeur) ON DELETE SET NULL,
    CONSTRAINT fk_transition_fournisseur_camion FOREIGN KEY (id_camion)
        REFERENCES camion(id_camion) ON DELETE SET NULL,
    CONSTRAINT fk_transition_fournisseur_paiement FOREIGN KEY (id_paiement)
        REFERENCES paiement(id_paiement) ON DELETE SET NULL,
    CONSTRAINT fk_transition_fournisseur_rapport FOREIGN KEY (id_rapport)
        REFERENCES rapport(id_rapport) ON DELETE SET NULL,
    CONSTRAINT fk_transition_fournisseur_bon FOREIGN KEY (id_bon)
        REFERENCES bon(id_bon) ON DELETE SET NULL
);
