CREATE TABLE client_permanent (
    id_clientpermanent INT AUTO_INCREMENT PRIMARY KEY,  -- Identifiant unique du client permanent
    montant_totale DECIMAL(10,2) NOT NULL,              -- Montant total associé au client permanent
    remise DECIMAL(5,2) CHECK (remise BETWEEN 0 AND 100);        -- Remise appliquée (optionnel)
    date_inscription DATE DEFAULT CURRENT_DATE NOT NULL,-- Date d'inscription (obligatoire)
    id_client INT,
    CONSTRAINT fk_client FOREIGN KEY (id_client)
        REFERENCES client(id_client) ON DELETE CASCADE
);