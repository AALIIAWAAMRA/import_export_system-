CREATE TABLE type_bon (
    id_typebon INT AUTO_INCREMENT PRIMARY KEY,   -- Identifiant unique pour chaque type de bon
    libelle VARCHAR(50) NOT NULL                  -- Libellé du type de bon (ex. "Bon de commande", "Bon de livraison", etc.)
);