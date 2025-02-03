CREATE TABLE stock (
    id_stock INT AUTO_INCREMENT PRIMARY KEY,
    quantite_disponible BIGINT NOT NULL CHECK (quantite_disponible >= 0), -- Vérifie que la quantité disponible est positive
    quantite_minimale BIGINT NOT NULL CHECK (quantite_minimale >= 0),     -- Vérifie que la quantité minimale est positive
    date_modification DATETIME DEFAULT CURRENT_TIMESTAMP
);