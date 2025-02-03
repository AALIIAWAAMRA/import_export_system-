CREATE TABLE transporter_expedition (
    id_chauffeur INT NOT NULL,
    id_camion INT NOT NULL,
    id_produit INT NOT NULL,
    id_expedition INT NOT NULL,
    quantite BIGINT NOT NULL CHECK (quantite > 0),
    date_transport DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_chauffeur, id_camion, id_produit, id_expedition),
    CONSTRAINT fk_transport_expedition_chauffeur FOREIGN KEY (id_chauffeur)
        REFERENCES chauffeur(id_chauffeur) ON DELETE CASCADE,
    CONSTRAINT fk_transport_expedition_camion FOREIGN KEY (id_camion)
        REFERENCES camion(id_camion) ON DELETE CASCADE,
    CONSTRAINT fk_transport_expedition_produit FOREIGN KEY (id_produit)
        REFERENCES produit(id_produit) ON DELETE CASCADE,
    CONSTRAINT fk_transport_expedition_expedition FOREIGN KEY (id_expedition)
        REFERENCES expedition(id_expedition) ON DELETE CASCADE
);