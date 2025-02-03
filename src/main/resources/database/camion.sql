CREATE TABLE camion (
    id_camion INT AUTO_INCREMENT PRIMARY KEY,          -- Clé primaire auto-incrémentée
    matricule VARCHAR(50) NOT NULL UNIQUE,             -- Matricule unique du camion
    capacite DECIMAL(10,2) NOT NULL CHECK (capacite > 0),
    -- Capacité positive du camion (en tonnes)
    volume DECIMAL(10,3) NOT NULL CHECK (volume > 0),
    -- Volume du camion (en m³), obligatoire et positif
    etat_maintenance VARCHAR(20) NOT NULL CHECK (etat_maintenance IN ('en service', 'en maintenance')),
    etat_occupation VARCHAR(20) NOT NULL CHECK (etat_occupation IN ('libre', 'occupé')),
    etat_assurance VARCHAR(20) NOT NULL CHECK (etat_assurance IN ('valide', 'expirée')),
    vignette VARCHAR(20) NOT NULL CHECK (vignette IN ('valide', 'expirée'))
);