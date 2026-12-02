CREATE DATABASE IF NOT EXISTS it_manager;

USE it_manager;

-- SITE
CREATE TABLE SITE (
    code_site INT PRIMARY KEY,
    nom_site VARCHAR(100),
    ville VARCHAR(100),
    adresse VARCHAR(255)
);

-- SERVICE
CREATE TABLE SERVICE (
    code_service INT PRIMARY KEY,
    nom_service VARCHAR(100),
    budget_annuel DECIMAL(12,2)
);

-- CATEGORIE
CREATE TABLE CATEGORIE (
    id_categorie INT PRIMARY KEY,
    libelle VARCHAR(100),
    duree_amortissement_ans INT
);

-- FOURNISSEUR
CREATE TABLE FOURNISSEUR (
    id_fournisseur INT PRIMARY KEY,
    raison_sociale VARCHAR(100),
    contact_email VARCHAR(150),
    telephone VARCHAR(20),
    delai_livraison_jours INT
);

-- LOGICIEL
CREATE TABLE LOGICIEL (
    id_logiciel INT PRIMARY KEY,
    nom_logiciel VARCHAR(100),
    editeur VARCHAR(100),
    version VARCHAR(50),
    type_licence VARCHAR(100)
);

-- COLLABORATEUR
CREATE TABLE COLLABORATEUR (
    matricule INT PRIMARY KEY,
    nom VARCHAR(100),
    prenom VARCHAR(100),
    email_professionnel VARCHAR(150) UNIQUE,
    telephone_interne VARCHAR(20),
    date_embauche DATE,
    code_site INT NOT NULL,
    code_service INT NOT NULL,
    FOREIGN KEY (code_site) REFERENCES SITE(code_site),
    FOREIGN KEY (code_service) REFERENCES SERVICE(code_service)
);

-- MATERIEL
CREATE TABLE MATERIEL (
    num_serie VARCHAR(100) PRIMARY KEY,
    marque VARCHAR(100),
    modele VARCHAR(100),
    date_achat DATE,
    prix_achat_ht DECIMAL(10,2),
    date_fin_garantie DATE,
    etat VARCHAR(50),
    id_categorie INT NOT NULL,
    id_fournisseur INT NOT NULL,
    FOREIGN KEY (id_categorie) REFERENCES CATEGORIE(id_categorie),
    FOREIGN KEY (id_fournisseur) REFERENCES FOURNISSEUR(id_fournisseur)
);

-- TICKET
CREATE TABLE TICKET (
    num_ticket INT PRIMARY KEY,
    date_ouverture DATE,
    description_panne TEXT,
    niveau_urgence VARCHAR(50),
    statut VARCHAR(50),
    date_cloture DATE,
    matricule INT NOT NULL,
    num_serie VARCHAR(100) NOT NULL,
    FOREIGN KEY (matricule) REFERENCES COLLABORATEUR(matricule),
    FOREIGN KEY (num_serie) REFERENCES MATERIEL(num_serie)
);

-- AFFECTER
CREATE TABLE AFFECTER (
    matricule INT,
    num_serie VARCHAR(100),
    date_attribution DATE,
    date_restitution DATE,
    commentaire_etat TEXT,
    PRIMARY KEY (matricule, num_serie),
    FOREIGN KEY (matricule) REFERENCES COLLABORATEUR(matricule),
    FOREIGN KEY (num_serie) REFERENCES MATERIEL(num_serie)
);

-- INSTALLER
CREATE TABLE INSTALLER (
    num_serie VARCHAR(100),
    id_logiciel INT,
    date_installation DATE,
    cle_licence VARCHAR(255),
    PRIMARY KEY (num_serie, id_logiciel),
    FOREIGN KEY (num_serie) REFERENCES MATERIEL(num_serie),
    FOREIGN KEY (id_logiciel) REFERENCES LOGICIEL(id_logiciel)
);