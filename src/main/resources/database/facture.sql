CREATE TABLE facture (
    id_facture INT AUTO_INCREMENT PRIMARY KEY,         -- Identifiant unique de la facture
    date_facture DATE NOT NULL DEFAULT CURRENT_DATE,     -- Date de la facture
    montant_totale DECIMAL(10,2) NOT NULL,               -- Montant total de la facture
    details TEXT,                                      -- Détails supplémentaires (optionnel)
    id_typefacture INT NULL,
    CONSTRAINT fk_typefacture FOREIGN KEY (id_typefacture)
        REFERENCES type_facture(id_typefacture) ON DELETE SET NULL
);