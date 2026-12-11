

CREATE DATABASE IF NOT EXISTS MedCare
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE MedCare;

CREATE TABLE IF NOT EXISTS medecin (
    id_medecin INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    specialite VARCHAR(100) NOT NULL,
    telephone VARCHAR(20),
    email VARCHAR(100),
    adresse VARCHAR(255),
    photo VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS utilisateur (
    id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    role ENUM('SECRETAIRE', 'MEDECIN') NOT NULL,
    id_medecin INT UNIQUE NULL,
    actif BOOLEAN DEFAULT TRUE,

    CONSTRAINT fk_utilisateur_medecin
    FOREIGN KEY (id_medecin)
    REFERENCES medecin(id_medecin)
);

CREATE TABLE IF NOT EXISTS patient (
    id_patient INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    cin VARCHAR(20) NOT NULL UNIQUE,
    telephone VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL,
    date_inscription DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS rendez_vous (
    id_rdv INT AUTO_INCREMENT PRIMARY KEY,
    id_patient INT NOT NULL,
    id_medecin INT NOT NULL,
    date_rdv DATE NOT NULL,
    heure_rdv TIME NOT NULL,
    date_demande DATETIME DEFAULT CURRENT_TIMESTAMP,

    statut ENUM(
        'En attente',
        'Accepté',
        'Refusé',
        'Terminé'
    ) NOT NULL DEFAULT 'En attente',

    commentaire TEXT,

    creneau_occupe VARCHAR(40) GENERATED ALWAYS AS (
        CASE
            WHEN statut IN ('Accepté', 'Terminé')
            THEN CONCAT(id_medecin, '|', date_rdv, '|', heure_rdv)
        END
    ) STORED,

    CONSTRAINT fk_rdv_patient
    FOREIGN KEY (id_patient)
    REFERENCES patient(id_patient)
    ON DELETE CASCADE,

    CONSTRAINT fk_rdv_medecin
    FOREIGN KEY (id_medecin)
    REFERENCES medecin(id_medecin),

    UNIQUE KEY uq_creneau_occupe (creneau_occupe),
    INDEX idx_rdv_date (date_rdv, heure_rdv),
    INDEX idx_rdv_statut (statut)
);

CREATE TABLE IF NOT EXISTS motif (
    id_motif INT AUTO_INCREMENT PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE IF NOT EXISTS rendez_vous_motif (
    id_rdv INT NOT NULL,
    id_motif INT NOT NULL,
    autre_precision VARCHAR(255),

    PRIMARY KEY (id_rdv, id_motif),

    FOREIGN KEY (id_rdv)
    REFERENCES rendez_vous(id_rdv)
    ON DELETE CASCADE,

    FOREIGN KEY (id_motif)
    REFERENCES motif(id_motif)
);


CREATE TABLE IF NOT EXISTS notification (
    id_notification INT AUTO_INCREMENT PRIMARY KEY,
    id_rdv INT NOT NULL,

    type_notification ENUM(
        'ACCEPTATION',
        'REFUS',
        'CHANGEMENT_DATE'
    ) NOT NULL,

    email_destinataire VARCHAR(100) NOT NULL,
    message TEXT,
    date_envoi DATETIME DEFAULT CURRENT_TIMESTAMP,
    statut_envoi ENUM('ENVOYEE', 'ECHEC') DEFAULT 'ECHEC',

    FOREIGN KEY (id_rdv)
    REFERENCES rendez_vous(id_rdv)
    ON DELETE CASCADE
);