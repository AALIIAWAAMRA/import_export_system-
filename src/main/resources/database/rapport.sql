CREATE TABLE rapport (
    id_rapport INT AUTO_INCREMENT PRIMARY KEY,         -- Identifiant unique pour chaque rapport
    type_rapport VARCHAR(100) NOT NULL,                 -- Type de rapport (ex. "Rapport de livraison", etc.)
    date_rapport DATE DEFAULT CURRENT_DATE NOT NULL,    -- Date du rapport (automatique)
    description TEXT                                    -- Description détaillée du rapport (optionnel)
);