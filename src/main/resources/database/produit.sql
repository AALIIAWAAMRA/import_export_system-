CREATE TABLE produit (
    id_produit INT AUTO_INCREMENT PRIMARY KEY,      -- Identifiant unique du produit (clé primaire auto-incrémentée)
    nom_produit VARCHAR(100) NOT NULL,               -- Nom du produit, obligatoire
    description TEXT,                                -- Description du produit
    prix_unitaire DECIMAL(10,2) NOT NULL CHECK (prix_unitaire >= 0), -- Prix unitaire du produit, ne peut être négatif
    quantite INT NOT NULL CHECK (quantite >= 0),       -- Quantité en stock, ne peut être négative
    categorie VARCHAR(100),                          -- Catégorie du produit
    tva DECIMAL(5,2) NOT NULL CHECK (tva >= 0 AND tva <= 100),  -- Taux de TVA, entre 0 et 100
    id_stock INT DEFAULT 1,
    CONSTRAINT fk_stock FOREIGN KEY (id_stock) 
        REFERENCES stock(id_stock) ON DELETE RESTRICT
);