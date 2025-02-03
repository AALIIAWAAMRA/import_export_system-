CREATE TABLE paiement (
    id_paiement INT AUTO_INCREMENT PRIMARY KEY,        -- Clé primaire auto-incrémentée
    date_paiement DATE DEFAULT CURRENT_DATE,           -- Date du paiement, par défaut la date actuelle
    methode_paiement VARCHAR(100) NOT NULL CHECK (methode_paiement IN ('espèce', 'à long terme', 'chèque bancaire', 'CCP')),
    -- Méthode de paiement avec validation
    montant_paiement DECIMAL(10,2) NOT NULL CHECK (montant_paiement > 0),
    -- Montant du paiement, doit être positif
    etat VARCHAR(100) NOT NULL CHECK (etat IN ('en attente', 'payé', 'annulé'))
);