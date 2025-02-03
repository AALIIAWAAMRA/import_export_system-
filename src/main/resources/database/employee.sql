CREATE TABLE employee (
    id_employee INT AUTO_INCREMENT PRIMARY KEY,            -- Clé primaire auto-incrémentée
    nom VARCHAR(100) NOT NULL,                             -- Nom de l'employé
    prenom VARCHAR(100) NOT NULL,                          -- Prénom de l'employé
    email VARCHAR(150) UNIQUE,                             -- Email unique de l'employé
    telephone VARCHAR(50) UNIQUE,                          -- Téléphone unique de l'employé
    salaire DECIMAL(10,2) CHECK (salaire > 0),             -- Salaire de l'employé (doit être positif)
    id_admin INT NULL,                                     -- Référence à un administrateur (clé étrangère)
    FOREIGN KEY (id_admin) REFERENCES admin(id_admin) ON DELETE SET NULL
);
