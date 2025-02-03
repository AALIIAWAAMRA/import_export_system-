CREATE TABLE chauffeur (
    id_chauffeur INT AUTO_INCREMENT PRIMARY KEY,  -- Identifiant unique du chauffeur (clé primaire auto-incrémentée)
    etat BOOLEAN ,                                 -- Statut du chauffeur (actif ou non)
    id_employee INT,                              -- Clé étrangère vers la table Employee
    CONSTRAINT fk_chauffeur_employee FOREIGN KEY (id_employee) 
        REFERENCES employee(id_employee)         -- Lien avec la table Employee
        ON DELETE CASCADE                        -- Si l'employé est supprimé, supprimer également le chauffeur
);
