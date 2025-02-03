CREATE TABLE comptable (
    id_comptable INT AUTO_INCREMENT PRIMARY KEY,         -- Clé primaire auto-incrémentée
    nom_utilisateur VARCHAR(100) NOT NULL UNIQUE,        -- Nom d'utilisateur unique
    mot_de_passe VARCHAR(255) NOT NULL,                  -- Mot de passe obligatoire
    id_employee INT,                                     -- Clé étrangère vers la table Employee
    CONSTRAINT fk_employee FOREIGN KEY (id_employee)
        REFERENCES employee(id_employee) ON DELETE CASCADE
);