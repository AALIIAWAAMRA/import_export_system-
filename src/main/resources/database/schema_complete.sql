-- Désactivation temporaire des vérifications des clés étrangères
SET FOREIGN_KEY_CHECKS = 0;

-- Suppression des tables existantes dans l'ordre inverse des dépendances
DROP TABLE IF EXISTS transporter_expedition;
DROP TABLE IF EXISTS transition_fournisseur;
DROP TABLE IF EXISTS transition_client;
DROP TABLE IF EXISTS facturation;
DROP TABLE IF EXISTS facture;
DROP TABLE IF EXISTS livraison;
DROP TABLE IF EXISTS client_permanent;
DROP TABLE IF EXISTS camion;
DROP TABLE IF EXISTS rapport;
DROP TABLE IF EXISTS paiement;
DROP TABLE IF EXISTS bon;
DROP TABLE IF EXISTS expedition;
DROP TABLE IF EXISTS gestionneur_stock;
DROP TABLE IF EXISTS comptable;
DROP TABLE IF EXISTS chauffeur;
DROP TABLE IF EXISTS fournisseur;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS commande;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS produit;
DROP TABLE IF EXISTS stock;
DROP TABLE IF EXISTS type_facture;
DROP TABLE IF EXISTS type_bon;
DROP TABLE IF EXISTS admin;

-- Réactivation des vérifications des clés étrangères
SET FOREIGN_KEY_CHECKS = 1;

--------------------------------------------------------------------
-- Création des tables dans l'ordre respectant les dépendances
--------------------------------------------------------------------

-- 1. Table admin
CREATE TABLE admin (
    id_admin INT PRIMARY KEY AUTO_INCREMENT,
    nom_utilisateur VARCHAR(100) NOT NULL UNIQUE, 
    mot_de_passe VARCHAR(255) NOT NULL,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(255) NOT NULL,
    telephone VARCHAR(50) UNIQUE
);

-- 2. Table type_bon
CREATE TABLE type_bon (
    id_typebon INT AUTO_INCREMENT PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL
);

-- 3. Table type_facture
CREATE TABLE type_facture (
    id_typefacture INT AUTO_INCREMENT PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL
);

-- 4. Table stock
CREATE TABLE stock (
    id_stock INT AUTO_INCREMENT PRIMARY KEY,
    quantite_disponible BIGINT NOT NULL CHECK (quantite_disponible >= 0),
    quantite_minimale BIGINT NOT NULL CHECK (quantite_minimale >= 0),
    date_modification DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 5. Table produit (dépend de stock)
CREATE TABLE produit (
    id_produit INT AUTO_INCREMENT PRIMARY KEY,
    nom_produit VARCHAR(100) NOT NULL,
    description TEXT,
    prix_unitaire DECIMAL(10,2) NOT NULL CHECK (prix_unitaire >= 0),
    quantite INT NOT NULL CHECK (quantite >= 0),
    categorie VARCHAR(100),
    tva DECIMAL(5,2) NOT NULL CHECK (tva >= 0 AND tva <= 100),
    id_stock INT DEFAULT 1,
    CONSTRAINT fk_stock FOREIGN KEY (id_stock) 
        REFERENCES stock(id_stock) ON DELETE CASCADE
);

-- 6. Table client
CREATE TABLE client (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nif VARCHAR(20) UNIQUE NOT NULL,
    nis VARCHAR(20) UNIQUE NOT NULL,
    ice VARCHAR(50) UNIQUE,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100),
    telephone VARCHAR(50) UNIQUE,
    email VARCHAR(255),
    adresse VARCHAR(255) NOT NULL
);

-- 7. Table commande
CREATE TABLE commande (
    id_commande INT AUTO_INCREMENT PRIMARY KEY,
    date_commande DATE DEFAULT CURRENT_DATE,
    montant_totale DECIMAL(10,2) NOT NULL CHECK (montant_totale > 0),
    etat VARCHAR(100) NOT NULL CHECK (etat IN ('créée', 'confirmée', 'livrée', 'annulée', 'perdue', 'arrivée'))
);

-- 8. Table employee (dépend de admin)
CREATE TABLE employee (
    id_employee INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    telephone VARCHAR(50) UNIQUE,
    salaire DECIMAL(10,2) CHECK (salaire > 0),
    id_admin INT NULL,
    FOREIGN KEY (id_admin) REFERENCES admin(id_admin) ON DELETE SET NULL
);

-- 9. Table fournisseur
CREATE TABLE fournisseur (
    id_fournisseur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100),
    telephone VARCHAR(50) UNIQUE,
    adresse VARCHAR(255) NOT NULL,
    email VARCHAR(255)
);

-- 10. Table chauffeur (dépend de employee)
CREATE TABLE chauffeur (
    id_chauffeur INT AUTO_INCREMENT PRIMARY KEY,
    etat BOOLEAN,
    id_employee INT,
    CONSTRAINT fk_chauffeur_employee FOREIGN KEY (id_employee)
        REFERENCES employee(id_employee) ON DELETE CASCADE
);

-- 11. Table comptable (dépend de employee)
CREATE TABLE comptable (
    id_comptable INT AUTO_INCREMENT PRIMARY KEY,
    nom_utilisateur VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    id_employee INT,
    CONSTRAINT fk_employee FOREIGN KEY (id_employee)
        REFERENCES employee(id_employee) ON DELETE CASCADE
);

-- 12. Table gestionneur_stock (dépend de stock et employee)
CREATE TABLE gestionneur_stock (
    id_gestionneur INT AUTO_INCREMENT PRIMARY KEY,
    nom_utilisateur VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    id_stock INT NULL,
    id_employee INT,
    CONSTRAINT fk_stock_gs FOREIGN KEY (id_stock)
        REFERENCES stock(id_stock) ON DELETE SET NULL,
    CONSTRAINT fk_employee_gs FOREIGN KEY (id_employee)
        REFERENCES employee(id_employee) ON DELETE CASCADE
);

-- 13. Table expedition
CREATE TABLE expedition (
    id_expedition INT AUTO_INCREMENT PRIMARY KEY,
    date_expedition DATE DEFAULT CURRENT_DATE,
    destination VARCHAR(255) NOT NULL,
    etat VARCHAR(100) NOT NULL CHECK (etat IN ('créée', 'confirmée', 'livrée', 'annulée', 'perdue', 'arrivée'))
);

-- 14. Table bon (dépend de type_bon)
CREATE TABLE bon (
    id_bon INT AUTO_INCREMENT PRIMARY KEY,
    date_bon DATE DEFAULT CURRENT_DATE NOT NULL,
    details TEXT,
    id_typebon INT NULL,
    CONSTRAINT fk_typebon FOREIGN KEY (id_typebon)
        REFERENCES type_bon(id_typebon) ON DELETE SET NULL
);

-- 15. Table paiement
CREATE TABLE paiement (
    id_paiement INT AUTO_INCREMENT PRIMARY KEY,
    date_paiement DATE DEFAULT CURRENT_DATE,
    methode_paiement VARCHAR(100) NOT NULL CHECK (methode_paiement IN ('espèce', 'à long terme', 'chèque bancaire', 'CCP')),
    montant_paiement DECIMAL(10,2) NOT NULL CHECK (montant_paiement > 0),
    etat VARCHAR(100) NOT NULL CHECK (etat IN ('en attente', 'payé', 'annulé'))
);

-- 16. Table rapport
CREATE TABLE rapport (
    id_rapport INT AUTO_INCREMENT PRIMARY KEY,
    type_rapport VARCHAR(100) NOT NULL,
    date_rapport DATE DEFAULT CURRENT_DATE NOT NULL,
    description TEXT
);

-- 17. Table camion
CREATE TABLE camion (
    id_camion INT AUTO_INCREMENT PRIMARY KEY,
    matricule VARCHAR(50) NOT NULL UNIQUE,
    capacite DECIMAL(10,2) NOT NULL CHECK (capacite > 0),
    volume DECIMAL(10,3) NOT NULL CHECK (volume > 0),
    etat_maintenance VARCHAR(20) NOT NULL CHECK (etat_maintenance IN ('en service', 'en maintenance')),
    etat_occupation VARCHAR(20) NOT NULL CHECK (etat_occupation IN ('libre', 'occupé')),
    etat_assurance VARCHAR(20) NOT NULL CHECK (etat_assurance IN ('valide', 'expirée')),
    vignette VARCHAR(20) NOT NULL CHECK (vignette IN ('valide', 'expirée'))
);

-- 18. Table client_permanent (dépend de client)
CREATE TABLE client_permanent (
    id_clientpermanent INT AUTO_INCREMENT PRIMARY KEY,
    montant_totale DECIMAL(10,2) NOT NULL,
    remise VARCHAR(50),
    date_inscription DATE DEFAULT CURRENT_DATE NOT NULL,
    id_client INT,
    CONSTRAINT fk_client FOREIGN KEY (id_client)
        REFERENCES client(id_client) ON DELETE CASCADE
);

-- 19. Table livraison (dépend de client, chauffeur, bon)
CREATE TABLE livraison (
    id_livraison INT AUTO_INCREMENT PRIMARY KEY,
    id_client INT NOT NULL,
    id_chauffeur INT NULL,
    id_bon INT NULL,
    date_livraison DATE DEFAULT CURRENT_DATE NOT NULL,
    CONSTRAINT fk_livraison_client FOREIGN KEY (id_client)
        REFERENCES client(id_client) ON DELETE CASCADE,
    CONSTRAINT fk_livraison_chauffeur FOREIGN KEY (id_chauffeur)
        REFERENCES chauffeur(id_chauffeur) ON DELETE SET NULL,
    CONSTRAINT fk_livraison_bon FOREIGN KEY (id_bon)
        REFERENCES bon(id_bon) ON DELETE SET NULL
);

-- 20. Table facture (dépend de type_facture)
CREATE TABLE facture (
    id_facture INT AUTO_INCREMENT PRIMARY KEY,
    date_facture DATE NOT NULL DEFAULT CURRENT_DATE,
    montant_totale DECIMAL(10,2) NOT NULL,
    details TEXT,
    id_typefacture INT NULL,
    CONSTRAINT fk_typefacture FOREIGN KEY (id_typefacture)
        REFERENCES type_facture(id_typefacture) ON DELETE SET NULL
);

-- 21. Table facturation (dépend de commande, produit, facture)
CREATE TABLE facturation (
    id_commande INT NOT NULL,
    id_produit INT NOT NULL,
    id_facture INT NOT NULL,
    quantite INT NOT NULL CHECK (quantite >= 0),
    montant DECIMAL(10,2) NOT NULL CHECK (montant > 0),
    PRIMARY KEY (id_commande, id_produit, id_facture),
    CONSTRAINT fk_facturation_commande FOREIGN KEY (id_commande)
        REFERENCES commande(id_commande) ON DELETE CASCADE,
    CONSTRAINT fk_facturation_produit FOREIGN KEY (id_produit)
        REFERENCES produit(id_produit) ON DELETE CASCADE,
    CONSTRAINT fk_facturation_facture FOREIGN KEY (id_facture)
        REFERENCES facture(id_facture) ON DELETE CASCADE
);

-- 22. Table transition_client (dépend de client, commande, chauffeur, camion, paiement, rapport)
CREATE TABLE transition_client (
    id_transition INT AUTO_INCREMENT PRIMARY KEY,
    date_transition DATE DEFAULT CURRENT_DATE NOT NULL,
    id_client INT NOT NULL,
    id_commande INT NOT NULL,
    id_chauffeur INT NULL,
    id_camion INT NULL,
    id_paiement INT NULL,
    id_rapport INT NULL,
    CONSTRAINT unique_client_commande UNIQUE (id_client, id_commande),
    CONSTRAINT fk_client_id FOREIGN KEY (id_client)
        REFERENCES client(id_client) ON DELETE CASCADE,
    CONSTRAINT fk_commande_id FOREIGN KEY (id_commande)
        REFERENCES commande(id_commande) ON DELETE CASCADE,
    CONSTRAINT fk_chauffeur_id FOREIGN KEY (id_chauffeur)
        REFERENCES chauffeur(id_chauffeur) ON DELETE SET NULL,
    CONSTRAINT fk_camion_id FOREIGN KEY (id_camion)
        REFERENCES camion(id_camion) ON DELETE SET NULL,
    CONSTRAINT fk_paiement_id FOREIGN KEY (id_paiement)
        REFERENCES paiement(id_paiement) ON DELETE SET NULL,
    CONSTRAINT fk_rapport_id FOREIGN KEY (id_rapport)
        REFERENCES rapport(id_rapport) ON DELETE SET NULL
);

-- 23. Table transition_fournisseur (dépend de fournisseur, commande, chauffeur, camion, paiement, rapport, bon)
CREATE TABLE transition_fournisseur (
    id_transition INT AUTO_INCREMENT PRIMARY KEY,
    date_transition DATE DEFAULT CURRENT_DATE NOT NULL,
    id_fournisseur INT NOT NULL,
    id_commande INT NOT NULL,
    id_chauffeur INT NULL,
    id_camion INT NULL,
    id_paiement INT NULL,
    id_rapport INT NULL,
    id_bon INT NULL,
    CONSTRAINT unique_fournisseur_commande UNIQUE (id_fournisseur, id_commande),
    CONSTRAINT fk_transition_fournisseur_fournisseur FOREIGN KEY (id_fournisseur)
        REFERENCES fournisseur(id_fournisseur) ON DELETE CASCADE,
    CONSTRAINT fk_transition_fournisseur_commande FOREIGN KEY (id_commande)
        REFERENCES commande(id_commande) ON DELETE CASCADE,
    CONSTRAINT fk_transition_fournisseur_chauffeur FOREIGN KEY (id_chauffeur)
        REFERENCES chauffeur(id_chauffeur) ON DELETE SET NULL,
    CONSTRAINT fk_transition_fournisseur_camion FOREIGN KEY (id_camion)
        REFERENCES camion(id_camion) ON DELETE SET NULL,
    CONSTRAINT fk_transition_fournisseur_paiement FOREIGN KEY (id_paiement)
        REFERENCES paiement(id_paiement) ON DELETE SET NULL,
    CONSTRAINT fk_transition_fournisseur_rapport FOREIGN KEY (id_rapport)
        REFERENCES rapport(id_rapport) ON DELETE SET NULL,
    CONSTRAINT fk_transition_fournisseur_bon FOREIGN KEY (id_bon)
        REFERENCES bon(id_bon) ON DELETE SET NULL
);

-- 24. Table transporter_expedition (dépend de chauffeur, camion, produit, expedition)
CREATE TABLE transporter_expedition (
    id_chauffeur INT NOT NULL,
    id_camion INT NOT NULL,
    id_produit INT NOT NULL,
    id_expedition INT NOT NULL,
    quantite BIGINT NOT NULL CHECK (quantite > 0),
    date_transport DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_chauffeur, id_camion, id_produit, id_expedition),
    CONSTRAINT fk_transport_expedition_chauffeur FOREIGN KEY (id_chauffeur)
        REFERENCES chauffeur(id_chauffeur) ON DELETE CASCADE,
    CONSTRAINT fk_transport_expedition_camion FOREIGN KEY (id_camion)
        REFERENCES camion(id_camion) ON DELETE CASCADE,
    CONSTRAINT fk_transport_expedition_produit FOREIGN KEY (id_produit)
        REFERENCES produit(id_produit) ON DELETE CASCADE,
    CONSTRAINT fk_transport_expedition_expedition FOREIGN KEY (id_expedition)
        REFERENCES expedition(id_expedition) ON DELETE CASCADE
);
