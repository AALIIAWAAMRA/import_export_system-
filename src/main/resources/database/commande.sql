CREATE TABLE commande (
    id_commande INT AUTO_INCREMENT PRIMARY KEY,      -- Clé primaire auto-incrémentée
    date_commande DATE DEFAULT CURRENT_DATE,         -- Date de commande par défaut, uniquement la date (pas d'heure)
    montant_totale DECIMAL(10,2) NOT NULL CHECK (montant_totale > 0), -- Montant total obligatoire, positif 
    etat VARCHAR(100) NOT NULL CHECK (etat IN ('créée', 'confirmée', 'livrée', 'annulée', 'perdue', 'arrivée'))
        -- État de la commande avec des valeurs prédéfinies
);