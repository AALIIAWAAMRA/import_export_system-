CREATE TABLE gestionneur_stock (
    id_gestionneur INT AUTO_INCREMENT PRIMARY KEY,       -- Clé primaire auto-incrémentée, identifiant unique du gestionnaire de stock
    nom_utilisateur VARCHAR(100) NOT NULL UNIQUE,        -- Nom d'utilisateur unique
    mot_de_passe VARCHAR(255) NOT NULL,                  -- Mot de passe obligatoire 
    id_stock INT NULL,                                   -- Clé étrangère vers la table Stock, identifiant du stock géré par ce gestionnaire
    id_employee INT,                                     -- Clé étrangère vers la table Employee, identifiant de l'employé associé à ce gestionnaire
    CONSTRAINT fk_stock_gs FOREIGN KEY (id_stock)
        REFERENCES stock(id_stock) ON DELETE SET NULL,
    CONSTRAINT fk_employee_gs FOREIGN KEY (id_employee)
        REFERENCES employee(id_employee) ON DELETE CASCADE
);