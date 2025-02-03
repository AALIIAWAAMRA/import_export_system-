CREATE TABLE facturation (
    id_commande INT NOT NULL,                          -- Clé étrangère vers Commande
    id_produit INT NOT NULL,                           -- Clé étrangère vers Produit
    id_facture INT NOT NULL,                           -- Clé étrangère vers Facture
    quantite INT NOT NULL CHECK (quantite >= 0),       -- Quantité facturée
    montant DECIMAL(10,2) NOT NULL CHECK (montant > 0), -- Montant facturé
    PRIMARY KEY (id_commande, id_produit, id_facture),
    CONSTRAINT fk_facturation_commande FOREIGN KEY (id_commande)
        REFERENCES commande(id_commande) ON DELETE CASCADE,
    CONSTRAINT fk_facturation_produit FOREIGN KEY (id_produit)
        REFERENCES produit(id_produit) ON DELETE CASCADE,
    CONSTRAINT fk_facturation_facture FOREIGN KEY (id_facture)
        REFERENCES facture(id_facture) ON DELETE CASCADE
);