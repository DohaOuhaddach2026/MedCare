

USE MedCare;


INSERT INTO medecin
(nom, prenom, specialite, telephone, email, adresse)
VALUES
('Amrani', 'Ahmed', 'Médecin généraliste',
 '0612345678', 'medecin@medcare.ma', 'Khenifra');


INSERT INTO utilisateur
(email, mot_de_passe, role, id_medecin)
VALUES
('secretaire@medcare.ma', 'HASH_A_REMPLACER', 'SECRETAIRE', NULL),
('medecin@medcare.ma', 'HASH_A_REMPLACER', 'MEDECIN', 1);

INSERT INTO patient
(nom, prenom, cin, telephone, email)
VALUES
('Benali', 'Ahmed', 'AB123456', '0612345678', 'ahmed@mail.com'),
('Idrissi', 'Salma', 'CD789012', '0623456789', 'salma@mail.com'),
('Alami', 'Youssef', 'EF345678', '0634567890', 'youssef@mail.com'),
('Bennis', 'Karim', 'GH901234', '0645678901', 'karim@mail.com'),
('Alaoui', 'Sara', 'IJ567890', '0656789012', 'sara@mail.com'),
('Fassi', 'Omar', 'KL123789', '0667890123', 'omar@mail.com'),
('Karimi', 'Nour', 'MN456123', '0678901234', 'nour@mail.com'),
('Haddad', 'Imane', 'OP789456', '0689012345', 'imane@mail.com');


INSERT INTO motif (libelle)
VALUES
('Maux de tête'),
('Douleurs au cou'),
('Douleurs abdominales'),
('Fièvre'),
('Fatigue'),
('Difficultés respiratoires'),
('Douleurs articulaires'),
('Autre'),
('Douleurs thoraciques'),
('Contrôle');


INSERT INTO rendez_vous
(id_patient, id_medecin, date_rdv, heure_rdv, statut)
VALUES
(1, 1, '2026-12-15', '10:00:00', 'En attente'),
(2, 1, '2026-12-16', '09:30:00', 'Accepté'),
(3, 1, '2026-12-17', '14:00:00', 'Accepté'),
(4, 1, '2026-12-16', '09:30:00', 'En attente'),
(5, 1, '2026-11-25', '10:00:00', 'Terminé'),
(6, 1, '2026-11-26', '11:00:00', 'Terminé'),
(7, 1, '2026-12-01', '09:00:00', 'Accepté'),
(8, 1, '2026-12-18', '15:30:00', 'En attente');

INSERT INTO rendez_vous_motif (id_rdv, id_motif)
VALUES
(1, 9),
(2, 4),
(3, 10),
(4, 1),
(5, 5),
(6, 3),
(7, 2),
(8, 6);


INSERT INTO notification
(id_rdv, type_notification, email_destinataire, message, statut_envoi)
VALUES
(2, 'ACCEPTATION', 'salma@mail.com',
 'Bonjour, la date choisie est disponible. Vous pouvez venir pour votre rendez-vous.',
 'ENVOYEE'),

(3, 'ACCEPTATION', 'youssef@mail.com',
 'Bonjour, la date choisie est disponible. Vous pouvez venir pour votre rendez-vous.',
 'ENVOYEE'),

(5, 'ACCEPTATION', 'sara@mail.com',
 'Bonjour, la date choisie est disponible. Vous pouvez venir pour votre rendez-vous.',
 'ENVOYEE'),

(6, 'ACCEPTATION', 'omar@mail.com',
 'Bonjour, la date choisie est disponible. Vous pouvez venir pour votre rendez-vous.',
 'ENVOYEE'),

(7, 'CHANGEMENT_DATE', 'nour@mail.com',
 'Bonjour, la date demandée n''était pas disponible. Votre rendez-vous est déplacé au 01/12 à 09:00.',
 'ENVOYEE');