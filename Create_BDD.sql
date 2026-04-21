--Création et remplissage de la base de donnée
CREATE DATABASE BDD_Ecole;

CREATE TABLE Specialite(
    id int AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    CONSTRAINT pk_Specialite PRIMARY KEY(id)
);


CREATE TABLE Prof(
    id int AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(50) DEFAULT NULL,
    age int DEFAULT NULL,
    CONSTRAINT pk_Prof PRIMARY KEY(id)
);


CREATE TABLE Eleve(
    id int AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(50) DEFAULT NULL,
    age int DEFAULT 18,
    CONSTRAINT pk_Eleve PRIMARY KEY(id)
);


CREATE TABLE Promotion(
    id INT AUTO_INCREMENT,
    annee YEAR DEFAULT (YEAR(CURDATE())),
    id_specialite INT NULL,
    CONSTRAINT pk_Promotion PRIMARY KEY(id),
    CONSTRAINT fk_Specialite_Promotion 
        FOREIGN KEY(id_specialite) REFERENCES Specialite(id) 
        ON DELETE SET NULL
);


CREATE TABLE Cours(
    id int AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    niveau ENUM("1","2","3","4") DEFAULT "1",
    id_specialite int NULL,
    CONSTRAINT pk_Cours PRIMARY KEY(id),
    CONSTRAINT fk_Specialite_Cours FOREIGN KEY(id_specialite) REFERENCES Specialite(id) ON DELETE SET NULL
);


CREATE TABLE Enseigner(
    id_prof int NOT NULL,
    id_cours int NOT NULL,
    CONSTRAINT fk_Prof_Enseigner FOREIGN KEY(id_prof) REFERENCES Prof(id) ON DELETE CASCADE,
    CONSTRAINT fk_Cours_Enseigner FOREIGN KEY(id_cours) REFERENCES Cours(id) ON DELETE CASCADE
);


CREATE TABLE Apprendre(
    id_eleve int NOT NULL,
    id_cours int NOT NULL,
    CONSTRAINT fk_Eleve_Apprendre FOREIGN KEY(id_eleve) REFERENCES Eleve(id) ON DELETE CASCADE,
    CONSTRAINT fk_Cours_Apprendre FOREIGN KEY(id_cours) REFERENCES Cours(id) ON DELETE CASCADE
);


CREATE TABLE Cours_Date(
    id int AUTO_INCREMENT,
    id_prof int NULL,
    id_cours int NOT NULL,
    date_cours DATE DEFAULT (CURRENT_DATE),
    CONSTRAINT pk_Cours_Date PRIMARY KEY(id),
    CONSTRAINT fk_Prof_Cours_Date FOREIGN KEY(id_prof) REFERENCES Prof(id) ON DELETE SET NULL,
    CONSTRAINT fk_Cours_Cours_Date FOREIGN KEY(id_cours) REFERENCES Cours(id) ON DELETE NO ACTION
);


CREATE TABLE Dossier(
    id int AUTO_INCREMENT,
    id_eleve int NOT NULL,
    id_promotion int NOT NULL,
    info VARCHAR(2550) NULL,
    blame_travail BOOLEAN DEFAULT false,
    blame_attitude BOOLEAN DEFAULT false,
    CONSTRAINT pk_Dossier PRIMARY KEY(id),
    CONSTRAINT fk_Eleve_Dossier FOREIGN KEY(id_eleve) REFERENCES Eleve(id) ON DELETE CASCADE,
    CONSTRAINT fk_Promotion_Dossier FOREIGN KEY(id_promotion) REFERENCES Promotion(id) ON DELETE NO ACTION
);


CREATE TABLE Note(
    id int AUTO_INCREMENT,
    id_dossier int NOT NULL,
    id_prof int NULL,
    id_cours int NOT NULL,
    note float(4.2) DEFAULT 0.00,
    CONSTRAINT pk_Note PRIMARY KEY(id),
    CONSTRAINT fk_Dossier_Note FOREIGN KEY(id_dossier) REFERENCES Dossier(id) ON DELETE CASCADE,
    CONSTRAINT fk_Prof_Note FOREIGN KEY(id_prof) REFERENCES Prof(id) ON DELETE SET NULL,
    CONSTRAINT fk_Cours_Note FOREIGN KEY(id_cours) REFERENCES Cours(id) ON DELETE NO ACTION
);


CREATE TABLE Absence(
    id_cours_date int NOT NULL,
    id_dossier int NOT NULL,
    retard int DEFAULT 15,
    justificatif BOOLEAN DEFAULT false,
    CONSTRAINT fk_Cours_Date_Absence FOREIGN KEY(id_cours_date) REFERENCES Cours_Date(id) ON DELETE CASCADE,
    CONSTRAINT fk_Dossier_Absence FOREIGN KEY(id_dossier) REFERENCES Dossier(id) ON DELETE CASCADE
);

CREATE TABLE Evenement(
    id int AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    type_evenement VARCHAR(50) DEFAULT NULL,
    date_evenement date NOT NULL,
    lieu VARCHAR(50) DEFAULT NULL,
    max_participants int NOT NULL DEFAULT 50,
    CONSTRAINT pk_Evenement PRIMARY KEY(id)
);

CREATE TABLE Partenaire(
    id int AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    domaine VARCHAR(50) DEFAULT NULL,
    CONSTRAINT pk_Partenaire PRIMARY KEY(id)
);

CREATE TABLE Organiser(
    id_partenaire int NULL,
    id_evenement int NOT NULL,
    budget float(8,2) DEFAULT (0.00),
    CONSTRAINT fk_Partenaire_Organiser FOREIGN KEY(id_partenaire) REFERENCES Partenaire(id) ON DELETE SET NULL,
    CONSTRAINT fk_Evenement_Organiser FOREIGN KEY(id_evenement) REFERENCES Evenement(id) ON DELETE CASCADE
);

CREATE TABLE Participer(
    id_eleve int NULL,
    id_evenement int NOT NULL,
    CONSTRAINT fk_Eleve_Participer FOREIGN KEY(id_eleve) REFERENCES Eleve(id) ON DELETE SET NULL,
    CONSTRAINT fk_Evenement_Participer FOREIGN KEY(id_evenement) REFERENCES Evenement(id) ON DELETE CASCADE
);



-- 1. Specialité (3)
INSERT INTO Specialite (nom) VALUES 
('Développement Logiciel'), 
('Administration Systèmes et Réseaux'), 
('Intelligence Artificielle');

-- 2. Prof (12) - Âge entre 25 et 55, email aléatoire/parfois nul
INSERT INTO Prof (nom, email, age) VALUES 
('Alain Turing', 'aturing@ecole.fr', 45),
('Grace Hopper', 'ghopper@ecole.fr', 55),
('Ada Lovelace', NULL, 32),
('Linus Torvalds', 'linus.t@ecole.fr', 50),
('Margaret Hamilton', 'mhamilton@ecole.fr', 48),
('Tim Berners-Lee', NULL, 41),
('Bjarne Stroustrup', 'bjarne@ecole.fr', 52),
('James Gosling', 'jgosling@ecole.fr', 47),
('Guido van Rossum', NULL, 39),
('Ken Thompson', 'kthompson@ecole.fr', 54),
('Dennis Ritchie', 'dritchie@ecole.fr', 29),
('Donald Knuth', NULL, 35);

-- 3. Eleve (50) - Âge entre 17 et 22, email aléatoire/parfois nul
INSERT INTO Eleve (nom, email, age) VALUES 
('Lucas Martin', 'lmartin@mail.com', 18), ('Emma Bernard', NULL, 19), 
('Thomas Dubois', 'tdubois@mail.com', 20), ('Chloé Thomas', 'cthomas@mail.com', 17), 
('Hugo Robert', NULL, 21), ('Camille Richard', 'crichard@mail.com', 22), 
('Léo Petit', 'lpetit@mail.com', 18), ('Manon Durand', 'mdurand@mail.com', 19), 
('Louis Leroy', NULL, 20), ('Jade Moreau', 'jmoreau@mail.com', 21), 
('Gabriel Simon', 'gsimon@mail.com', 17), ('Léa Laurent', NULL, 18), 
('Arthur Lefevre', 'alefevre@mail.com', 19), ('Juliette Michel', 'jmichel@mail.com', 20), 
('Jules Garcia', NULL, 22), ('Alice David', 'adavid@mail.com', 18), 
('Paul Bertrand', 'pbertrand@mail.com', 19), ('Zoé Roux', NULL, 20), 
('Nathan Vincent', 'nvincent@mail.com', 21), ('Sarah Fournier', 'sfournier@mail.com', 17), 
('Victor Morel', NULL, 18), ('Eva Girard', 'egirard@mail.com', 19), 
('Mathis Andre', 'mandre@mail.com', 20), ('Clara Bonnet', NULL, 21), 
('Antoine Dupont', 'adupont@mail.com', 22), ('Inès Lambert', 'ilambert@mail.com', 18), 
('Raphaël Fontaine', NULL, 19), ('Anaïs Rousseau', 'arousseau@mail.com', 20), 
('Gaspard Blanc', 'gblanc@mail.com', 17), ('Léna Guerin', NULL, 18), 
('Maël Muller', 'mmuller@mail.com', 19), ('Lola Henry', 'lhenry@mail.com', 20), 
('Romain Roussel', NULL, 21), ('Romane Nicolas', 'rnicolas@mail.com', 22), 
('Axel Perrin', 'aperrin@mail.com', 18), ('Célia Mathieu', 'cmathieu@mail.com', 19), 
('Ethan Clement', NULL, 20), ('Ambre Gauthier', 'agauthier@mail.com', 17), 
('Noah Dumont', 'ndumont@mail.com', 18), ('Margaux Marchand', NULL, 19), 
('Tom Lemaire', 'tlemaire@mail.com', 20), ('Lucie Denis', 'ldenis@mail.com', 21), 
('Baptiste Meyer', NULL, 22), ('Marie Colin', 'mcolin@mail.com', 18), 
('Clément Herman', 'cherman@mail.com', 19), ('Elisa Vidal', NULL, 20), 
('Maxime Caron', 'mcaron@mail.com', 17), ('Lise Picard', 'lpicard@mail.com', 18), 
('Alexandre Joly', NULL, 19), ('Julia Blanc', 'jblanc@mail.com', 20);

-- 4. Promotion (7)
INSERT INTO Promotion (annee, id_specialite) VALUES 
('2023', 1), ('2024', 1), ('2025', 1), 
('2024', 2), ('2025', 2), 
('2024', 3), ('2025', 3);

-- 5. Cours (20) - niveau ("1","2","3","4")
INSERT INTO Cours (nom, niveau, id_specialite) VALUES 
('Algorithmique', '1', 1), ('Programmation C', '1', 1), 
('Base de données', '2', 1), ('Développement Web', '2', 1), 
('Architecture Java', '3', 1), ('Sécurité Logicielle', '4', 1), 
('Réseaux IP', '1', 2), ('Linux Fondations', '1', 2), 
('Administration Windows', '2', 2), ('Cybersécurité', '3', 2), 
('Cloud Computing', '4', 2), ('Virtualisation', '3', 2), 
('Mathématiques Discrètes', '1', 3), ('Statistiques', '2', 3), 
('Machine Learning', '3', 3), ('Deep Learning', '4', 3), 
('Traitement du Langage', '4', 3), ('Vision par Ordinateur', '3', 3), 
('Gestion de Projet', '2', NULL), ('Anglais Technique', '1', NULL);

-- 6. Enseigner (20)
INSERT INTO Enseigner (id_prof, id_cours) VALUES 
(1, 1), (1, 2), (2, 3), (3, 4), (4, 5), 
(5, 6), (6, 7), (7, 8), (8, 9), (9, 10), 
(10, 11), (11, 12), (12, 13), (1, 14), (2, 15), 
(3, 16), (4, 17), (5, 18), (6, 19), (7, 20);

-- 7. Apprendre (200) - 4 cours par élève (50 * 4 = 200)
INSERT INTO Apprendre (id_eleve, id_cours) VALUES 
(1,1),(1,2),(1,3),(1,19), (2,1),(2,2),(2,3),(2,19), (3,1),(3,2),(3,3),(3,19), (4,1),(4,2),(4,3),(4,19), (5,1),(5,2),(5,3),(5,19),
(6,4),(6,5),(6,6),(6,20), (7,4),(7,5),(7,6),(7,20), (8,4),(8,5),(8,6),(8,20), (9,4),(9,5),(9,6),(9,20), (10,4),(10,5),(10,6),(10,20),
(11,7),(11,8),(11,9),(11,19), (12,7),(12,8),(12,9),(12,19), (13,7),(13,8),(13,9),(13,19), (14,7),(14,8),(14,9),(14,19), (15,7),(15,8),(15,9),(15,19),
(16,10),(16,11),(16,12),(16,20), (17,10),(17,11),(17,12),(17,20), (18,10),(18,11),(18,12),(18,20), (19,10),(19,11),(19,12),(19,20), (20,10),(20,11),(20,12),(20,20),
(21,13),(21,14),(21,15),(21,19), (22,13),(22,14),(22,15),(22,19), (23,13),(23,14),(23,15),(23,19), (24,13),(24,14),(24,15),(24,19), (25,13),(25,14),(25,15),(25,19),
(26,16),(26,17),(26,18),(26,20), (27,16),(27,17),(27,18),(27,20), (28,16),(28,17),(28,18),(28,20), (29,16),(29,17),(29,18),(29,20), (30,16),(30,17),(30,18),(30,20),
(31,1),(31,4),(31,7),(31,10), (32,1),(32,4),(32,7),(32,10), (33,1),(33,4),(33,7),(33,10), (34,1),(34,4),(34,7),(34,10), (35,1),(35,4),(35,7),(35,10),
(36,2),(36,5),(36,8),(36,11), (37,2),(37,5),(37,8),(37,11), (38,2),(38,5),(38,8),(38,11), (39,2),(39,5),(39,8),(39,11), (40,2),(40,5),(40,8),(40,11),
(41,3),(41,6),(41,9),(41,12), (42,3),(42,6),(42,9),(42,12), (43,3),(43,6),(43,9),(43,12), (44,3),(44,6),(44,9),(44,12), (45,3),(45,6),(45,9),(45,12),
(46,13),(46,16),(46,19),(46,20), (47,13),(47,16),(47,19),(47,20), (48,13),(48,16),(48,19),(48,20), (49,13),(49,16),(49,19),(49,20), (50,13),(50,16),(50,19),(50,20);

-- 8. Cours_Date (90)
INSERT INTO Cours_Date (id_prof, id_cours, date_cours) VALUES 
(1,1,'2024-09-01'), (1,1,'2024-09-08'), (1,1,'2024-09-15'), (1,1,'2024-09-22'), (1,2,'2024-09-02'),
(1,2,'2024-09-09'), (2,3,'2024-09-03'), (2,3,'2024-09-10'), (2,3,'2024-09-17'), (3,4,'2024-09-04'),
(3,4,'2024-09-11'), (3,4,'2024-09-18'), (3,4,'2024-09-25'), (4,5,'2024-09-05'), (4,5,'2024-09-12'),
(5,6,'2024-09-06'), (5,6,'2024-09-13'), (6,7,'2024-09-07'), (6,7,'2024-09-14'), (6,7,'2024-09-21'),
(7,8,'2024-10-01'), (7,8,'2024-10-08'), (7,8,'2024-10-15'), (8,9,'2024-10-02'), (8,9,'2024-10-09'),
(9,10,'2024-10-03'), (9,10,'2024-10-10'), (10,11,'2024-10-04'), (10,11,'2024-10-11'), (11,12,'2024-10-05'),
(11,12,'2024-10-12'), (12,13,'2024-10-06'), (12,13,'2024-10-13'), (1,14,'2024-10-07'), (1,14,'2024-10-14'),
(2,15,'2024-11-01'), (2,15,'2024-11-08'), (3,16,'2024-11-02'), (3,16,'2024-11-09'), (4,17,'2024-11-03'),
(4,17,'2024-11-10'), (5,18,'2024-11-04'), (5,18,'2024-11-11'), (6,19,'2024-11-05'), (6,19,'2024-11-12'),
(7,20,'2024-11-06'), (7,20,'2024-11-13'), (1,1,'2024-11-15'), (1,2,'2024-11-16'), (2,3,'2024-11-17'),
(3,4,'2024-12-01'), (4,5,'2024-12-02'), (5,6,'2024-12-03'), (6,7,'2024-12-04'), (7,8,'2024-12-05'),
(8,9,'2024-12-06'), (9,10,'2024-12-07'), (10,11,'2024-12-08'), (11,12,'2024-12-09'), (12,13,'2024-12-10'),
(1,14,'2024-12-11'), (2,15,'2024-12-12'), (3,16,'2024-12-13'), (4,17,'2024-12-14'), (5,18,'2024-12-15'),
(6,19,'2024-12-16'), (7,20,'2024-12-17'), (1,1,'2025-01-05'), (1,2,'2025-01-06'), (2,3,'2025-01-07'),
(3,4,'2025-01-08'), (4,5,'2025-01-09'), (5,6,'2025-01-10'), (6,7,'2025-01-11'), (7,8,'2025-01-12'),
(8,9,'2025-01-13'), (9,10,'2025-01-14'), (10,11,'2025-01-15'), (11,12,'2025-01-16'), (12,13,'2025-01-17'),
(1,14,'2025-01-18'), (2,15,'2025-01-19'), (3,16,'2025-01-20'), (4,17,'2025-01-21'), (5,18,'2025-01-22'),
(6,19,'2025-01-23'), (7,20,'2025-01-24'), (1,1,'2025-01-25'), (2,2,'2025-01-26'), (3,3,'2025-01-27');

-- 9. Dossier (75) - 50 dossiers initiaux + 25 redoublants/réorientations
INSERT INTO Dossier (id_eleve, id_promotion, info, blame_travail, blame_attitude) VALUES 
(1,1,'Bon élève',false,false), (2,1,'Difficultés en maths',false,false), (3,1,'Attitude à revoir',false,true), 
(4,1,'Excellent',false,false), (5,2,'Absentéisme',true,false), (6,2,'RAS',false,false), 
(7,2,'Très motivé',false,false), (8,2,'Bavarde souvent',false,true), (9,3,'RAS',false,false), 
(10,3,'Peut mieux faire',true,false), (11,3,'RAS',false,false), (12,3,'RAS',false,false), 
(13,4,'Bon niveau',false,false), (14,4,'RAS',false,false), (15,4,'Problèmes de concentration',true,true), 
(16,4,'Alerte travail',true,false), (17,5,'Excellent trimestre',false,false), (18,5,'RAS',false,false), 
(19,5,'En progrès',false,false), (20,5,'RAS',false,false), (21,6,'Très investi',false,false), 
(22,6,'RAS',false,false), (23,6,'Travail insuffisant',true,false), (24,6,'RAS',false,false), 
(25,7,'RAS',false,false), (26,7,'Participatif',false,false), (27,7,'Dort en cours',false,true), 
(28,7,'RAS',false,false), (29,1,'RAS',false,false), (30,2,'RAS',false,false), 
(31,3,'Manque de rigueur',true,false), (32,4,'Bonnes idées',false,false), (33,5,'RAS',false,false), 
(34,6,'Leader de groupe',false,false), (35,7,'RAS',false,false), (36,1,'RAS',false,false), 
(37,2,'RAS',false,false), (38,3,'Très bon niveau',false,false), (39,4,'RAS',false,false), 
(40,5,'RAS',false,false), (41,6,'A surveiller',true,true), (42,7,'RAS',false,false), 
(43,1,'RAS',false,false), (44,2,'RAS',false,false), (45,3,'Baisse de régime',true,false), 
(46,4,'RAS',false,false), (47,5,'RAS',false,false), (48,6,'Exceptionnel',false,false), 
(49,7,'RAS',false,false), (50,1,'RAS',false,false), 
-- Redoublements / 2e dossier
(1,2,'Redoublement',false,false), (3,2,'Redoublement',true,true), (5,3,'Réorientation',false,false),
(7,3,'RAS',false,false), (9,4,'Passage anticipé',false,false), (11,4,'RAS',false,false),
(13,5,'RAS',false,false), (15,5,'Dernier avertissement',true,true), (17,6,'RAS',false,false),
(19,6,'Changement spécialité',false,false), (21,7,'RAS',false,false), (23,7,'Alerte',true,false),
(25,1,'RAS',false,false), (27,2,'Réveil demandé',true,true), (29,3,'RAS',false,false),
(31,4,'RAS',false,false), (33,5,'RAS',false,false), (35,6,'RAS',false,false),
(37,7,'RAS',false,false), (39,1,'RAS',false,false), (41,2,'Suivi régulier',true,false),
(43,3,'RAS',false,false), (45,4,'RAS',false,false), (47,5,'RAS',false,false), (49,6,'RAS',false,false);

-- 10. Note (300) - 4 notes par dossier en moyenne (75 * 4 = 300)
-- Professeurs assignés : Prof(1) => Cours(1,2), Prof(2) => Cours(3), etc...
INSERT INTO Note (id_dossier, id_prof, id_cours, note) VALUES 
(1,1,1,14.5), (1,1,2,12.0), (1,2,3,16.0), (1,6,19,15.5), (2,1,1,9.0), (2,1,2,10.5), (2,2,3,11.0), (2,6,19,13.0),
(3,1,1,8.5), (3,1,2,7.0), (3,2,3,10.0), (3,6,19,9.5), (4,1,1,18.0), (4,1,2,17.5), (4,2,3,19.0), (4,6,19,16.5),
(5,1,1,11.0), (5,1,2,10.0), (5,2,3,12.5), (5,6,19,14.0), (6,3,4,15.0), (6,4,5,14.5), (6,5,6,16.0), (6,7,20,13.5),
(7,3,4,17.0), (7,4,5,16.5), (7,5,6,18.0), (7,7,20,15.0), (8,3,4,10.0), (8,4,5,9.5), (8,5,6,11.0), (8,7,20,12.0),
(9,3,4,13.0), (9,4,5,14.0), (9,5,6,12.5), (9,7,20,15.0), (10,3,4,8.0), (10,4,5,7.5), (10,5,6,9.0), (10,7,20,11.0),
(11,6,7,14.0), (11,7,8,13.5), (11,8,9,15.0), (11,6,19,16.0), (12,6,7,12.0), (12,7,8,11.5), (12,8,9,14.0), (12,6,19,13.5),
(13,6,7,16.0), (13,7,8,15.5), (13,8,9,17.0), (13,6,19,18.0), (14,6,7,13.0), (14,7,8,14.5), (14,8,9,12.0), (14,6,19,15.0),
(15,6,7,6.0), (15,7,8,5.5), (15,8,9,7.0), (15,6,19,9.0), (16,9,10,10.0), (16,10,11,9.5), (16,11,12,11.0), (16,7,20,12.5),
(17,9,10,18.0), (17,10,11,17.5), (17,11,12,19.0), (17,7,20,18.5), (18,9,10,14.0), (18,10,11,15.0), (18,11,12,13.5), (18,7,20,14.5),
(19,9,10,12.0), (19,10,11,13.5), (19,11,12,14.0), (19,7,20,15.0), (20,9,10,13.0), (20,10,11,12.5), (20,11,12,14.5), (20,7,20,16.0),
(21,12,13,16.0), (21,1,14,15.5), (21,2,15,17.0), (21,6,19,18.0), (22,12,13,14.0), (22,1,14,13.5), (22,2,15,15.0), (22,6,19,16.0),
(23,12,13,7.0), (23,1,14,6.5), (23,2,15,8.0), (23,6,19,9.5), (24,12,13,13.0), (24,1,14,14.5), (24,2,15,12.0), (24,6,19,15.0),
(25,12,13,12.0), (25,1,14,11.5), (25,2,15,13.0), (25,6,19,14.5), (26,3,16,15.0), (26,4,17,14.5), (26,5,18,16.0), (26,7,20,17.0),
(27,3,16,8.0), (27,4,17,7.5), (27,5,18,9.0), (27,7,20,10.5), (28,3,16,13.0), (28,4,17,14.0), (28,5,18,12.5), (28,7,20,15.0),
(29,3,16,14.0), (29,4,17,13.5), (29,5,18,15.0), (29,7,20,16.0), (30,3,16,11.0), (30,4,17,10.5), (30,5,18,12.0), (30,7,20,13.5),
(31,1,1,10.0), (31,3,4,9.5), (31,6,7,11.0), (31,9,10,12.5), (32,1,1,15.0), (32,3,4,14.5), (32,6,7,16.0), (32,9,10,17.0),
(33,1,1,12.0), (33,3,4,13.0), (33,6,7,14.5), (33,9,10,15.0), (34,1,1,16.0), (34,3,4,15.5), (34,6,7,17.0), (34,9,10,18.5),
(35,1,1,13.0), (35,3,4,12.5), (35,6,7,14.0), (35,9,10,15.0), (36,1,2,14.0), (36,4,5,13.5), (36,7,8,15.0), (36,10,11,16.0),
(37,1,2,12.0), (37,4,5,11.5), (37,7,8,13.0), (37,10,11,14.5), (38,1,2,18.0), (38,4,5,17.5), (38,7,8,19.0), (38,10,11,18.5),
(39,1,2,13.0), (39,4,5,14.0), (39,7,8,12.5), (39,10,11,15.0), (40,1,2,14.0), (40,4,5,13.5), (40,7,8,15.0), (40,10,11,16.0),
(41,2,3,6.0), (41,5,6,5.5), (41,8,9,7.0), (41,11,12,8.5), (42,2,3,14.0), (42,5,6,13.5), (42,8,9,15.0), (42,11,12,16.0),
(43,2,3,15.0), (43,5,6,14.5), (43,8,9,16.0), (43,11,12,17.0), (44,2,3,13.0), (44,5,6,12.5), (44,8,9,14.0), (44,11,12,15.0),
(45,2,3,9.0), (45,5,6,8.5), (45,8,9,10.0), (45,11,12,11.5), (46,12,13,12.0), (46,3,16,11.5), (46,6,19,13.0), (46,7,20,14.5),
(47,12,13,14.0), (47,3,16,13.5), (47,6,19,15.0), (47,7,20,16.0), (48,12,13,19.0), (48,3,16,18.5), (48,6,19,20.0), (48,7,20,19.5),
(49,12,13,13.0), (49,3,16,14.0), (49,6,19,12.5), (49,7,20,15.0), (50,12,13,15.0), (50,3,16,14.5), (50,6,19,16.0), (50,7,20,17.0),
(51,1,1,15.0), (51,1,2,14.0), (51,2,3,16.5), (51,6,19,17.0), (52,1,1,8.0), (52,1,2,7.5), (52,2,3,9.0), (52,6,19,10.5),
(53,1,1,11.0), (53,1,2,10.5), (53,2,3,12.0), (53,6,19,13.5), (54,3,4,14.0), (54,4,5,13.5), (54,5,6,15.0), (54,7,20,16.0),
(55,3,4,18.0), (55,4,5,17.5), (55,5,6,19.0), (55,7,20,18.5), (56,6,7,12.0), (56,7,8,11.5), (56,8,9,13.0), (56,6,19,14.5),
(57,6,7,15.0), (57,7,8,14.5), (57,8,9,16.0), (57,6,19,17.0), (58,9,10,7.0), (58,10,11,6.5), (58,11,12,8.0), (58,7,20,9.5),
(59,9,10,16.0), (59,10,11,15.5), (59,11,12,17.0), (59,7,20,18.0), (60,12,13,14.0), (60,1,14,13.5), (60,2,15,15.0), (60,6,19,16.0),
(61,12,13,13.0), (61,1,14,12.5), (61,2,15,14.0), (61,6,19,15.0), (62,3,16,9.0), (62,4,17,8.5), (62,5,18,10.0), (62,7,20,11.5),
(63,3,16,12.0), (63,4,17,11.5), (63,5,18,13.0), (63,7,20,14.5), (64,1,1,6.0), (64,3,4,5.5), (64,6,7,7.0), (64,9,10,8.5),
(65,1,1,14.0), (65,3,4,13.5), (65,6,7,15.0), (65,9,10,16.0), (66,1,2,15.0), (66,4,5,14.5), (66,7,8,16.0), (66,10,11,17.0),
(67,1,2,13.0), (67,4,5,12.5), (67,7,8,14.0), (67,10,11,15.0), (68,2,3,12.0), (68,5,6,11.5), (68,8,9,13.0), (68,11,12,14.5),
(69,2,3,16.0), (69,5,6,15.5), (69,8,9,17.0), (69,11,12,18.0), (70,12,13,14.0), (70,3,16,13.5), (70,6,19,15.0), (70,7,20,16.0),
(71,12,13,10.0), (71,3,16,9.5), (71,6,19,11.0), (71,7,20,12.5), (72,1,1,15.0), (72,1,2,14.5), (72,2,3,16.0), (72,6,19,17.0),
(73,3,4,13.0), (73,4,5,12.5), (73,5,6,14.0), (73,7,20,15.0), (74,6,7,14.0), (74,7,8,13.5), (74,8,9,15.0), (74,6,19,16.0),
(75,9,10,12.0), (75,10,11,11.5), (75,11,12,13.0), (75,7,20,14.5);

-- 11. Absence (50) - Retards en minutes, quelques retards importants (> 60)
INSERT INTO Absence (id_cours_date, id_dossier, retard, justificatif) VALUES 
(1, 1, 15, false), (2, 5, 20, false), (3, 3, 120, false), -- retard > 60
(4, 2, 10, true), (5, 8, 45, false), (6, 4, 15, false), 
(7, 10, 90, true), -- retard > 60
(8, 15, 30, false), (9, 6, 25, false), (10, 23, 65, false), -- retard > 60
(11, 27, 15, false), (12, 11, 10, true), (13, 31, 15, false), 
(14, 16, 15, false), (15, 41, 180, true), -- retard > 60
(16, 7, 5, false), (17, 12, 10, false), (18, 45, 15, false), 
(19, 13, 20, false), (20, 25, 45, true), (21, 14, 10, false), 
(22, 52, 15, false), (23, 17, 120, false), -- retard > 60
(24, 18, 15, false), (25, 64, 30, false), (26, 19, 10, true), 
(27, 20, 15, false), (28, 71, 90, true), -- retard > 60
(29, 21, 20, false), (30, 22, 15, false), (31, 24, 45, false), 
(32, 26, 15, false), (33, 28, 10, true), (34, 29, 15, false), 
(35, 30, 65, false), -- retard > 60
(36, 32, 20, false), (37, 33, 15, false), (38, 34, 30, true), 
(39, 35, 15, false), (40, 36, 10, false), (41, 37, 15, false), 
(42, 38, 120, false), -- retard > 60
(43, 39, 25, false), (44, 40, 15, true), (45, 42, 10, false), 
(46, 43, 45, false), (47, 44, 15, false), (48, 46, 90, true), -- retard > 60
(49, 47, 15, false), (50, 48, 20, false);


INSERT INTO Partenaire (nom, domaine) VALUES
('Capgemini', 'Informatique'),
('Sopra Steria', 'Informatique'),
('Orange', 'Télécom'),
('Thales', 'Défense'),
('Dassault Systèmes', 'Logiciel'),
('BNP Paribas', 'Banque'),
('Société Générale', 'Banque'),
('OVHcloud', 'Cloud'),
('Atos', 'Informatique'),
('Ubisoft', 'Jeu vidéo');

INSERT INTO Evenement (nom, type_evenement, date_evenement, lieu, max_participants) VALUES
('Hackathon IA', 'Compétition', '2026-04-10', 'Amphi A', 120),
('Forum Entreprises', 'Networking', '2026-05-15', 'Hall principal', 300),
('Conférence Cybersécurité', 'Conférence', '2026-03-20', 'Amphi B', 150),
('Workshop Cloud', NULL, '2026-06-01', 'Salle TP 1', 30),
('Soirée BDE', 'Festif', '2026-04-25', 'Cafétéria', 200),
('Formation Git', 'Formation', '2026-03-30', 'Salle TP 2', 25),
('Conférence IA', 'Conférence', '2026-05-10', 'Amphi A', 120),
('Tournoi Gaming', 'Compétition', '2026-04-18', 'Salle informatique', 40),
('Atelier CV', NULL, '2026-03-28', 'Salle 101', 35),
('Meetup Dev', 'Networking', '2026-06-05', 'Amphi C', 100),
('Conférence Blockchain', 'Conférence', '2026-05-22', 'Amphi B', 150),
('Workshop DevOps', 'Formation', '2026-06-12', 'Salle TP 3', 30),
('Soirée Alumni', 'Networking', '2026-06-20', 'Hall principal', 250),
('Hackathon Web', 'Compétition', '2026-04-12', 'Salle info', 50),
('Formation SQL', 'Formation', '2026-03-27', 'Salle TP 1', 25),
('Conférence Data', NULL, '2026-05-18', 'Amphi C', 100),
('Atelier LinkedIn', 'Formation', '2026-04-02', 'Salle 102', 30),
('LAN Party', 'Festif', '2026-04-30', 'Salle info', 80),
('Pitch Startup', 'Compétition', '2026-05-25', 'Amphi A', 120),
('Forum Stage', 'Networking', '2026-06-15', 'Hall principal', 300);

INSERT INTO Participer (id_eleve, id_evenement) VALUES
(1,1),(2,1),(3,1),(4,1),(5,1),(6,2),(7,2),(8,2),(9,2),(10,2),
(11,3),(12,3),(13,3),(14,3),(15,3),(16,4),(17,4),(18,4),(19,4),(20,4),
(21,5),(22,5),(23,5),(24,5),(25,5),(26,6),(27,6),(28,6),(29,6),(30,6),
(31,7),(32,7),(33,7),(34,7),(35,7),(36,8),(37,8),(38,8),(39,8),(40,8),
(41,9),(42,9),(43,9),(44,9),(45,9),(46,10),(47,10),(48,10),(49,10),(50,10),

(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(7,8),(8,9),(9,10),(10,11),
(11,12),(12,13),(13,14),(14,15),(15,16),(16,17),(17,18),(18,19),(19,20),(20,1),
(21,2),(22,3),(23,4),(24,5),(25,6),(26,7),(27,8),(28,9),(29,10),(30,11),
(31,12),(32,13),(33,14),(34,15),(35,16),(36,17),(37,18),(38,19),(39,20),(40,1),
(41,2),(42,3),(43,4),(44,5),(45,6),(46,7),(47,8),(48,9),(49,10),(50,11),

(1,3),(2,4),(3,5),(4,6),(5,7),(6,8),(7,9),(8,10),(9,11),(10,12),
(11,13),(12,14),(13,15),(14,16),(15,17),(16,18),(17,19),(18,20),(19,1),(20,2),
(21,3),(22,4),(23,5),(24,6),(25,7),(26,8),(27,9),(28,10),(29,11),(30,12),
(31,13),(32,14),(33,15),(34,16),(35,17),(36,18),(37,19),(38,20),(39,1),(40,2),
(41,3),(42,4),(43,5),(44,6),(45,7),(46,8),(47,9),(48,10),(49,11),(50,12),

(1,4),(2,5),(3,6),(4,7),(5,8),(6,9),(7,10),(8,11),(9,12),(10,13),
(11,14),(12,15),(13,16),(14,17),(15,18),(16,19),(17,20),(18,1),(19,2),(20,3),
(21,4),(22,5),(23,6),(24,7),(25,8),(26,9),(27,10),(28,11),(29,12),(30,13),
(31,14),(32,15),(33,16),(34,17),(35,18),(36,19),(37,20),(38,1),(39,2),(40,3),
(41,4),(42,5),(43,6),(44,7),(45,8),(46,9),(47,10),(48,11),(49,12),(50,13),

(1,5),(2,6),(3,7),(4,8),(5,9),(6,10),(7,11),(8,12),(9,13),(10,14),
(11,15),(12,16),(13,17),(14,18),(15,19),(16,20),(17,1),(18,2),(19,3),(20,4),
(21,5),(22,6),(23,7),(24,8),(25,9),(26,10),(27,11),(28,12),(29,13),(30,14),
(31,15),(32,16),(33,17),(34,18),(35,19),(36,20),(37,1),(38,2),(39,3),(40,4),
(41,5),(42,6),(43,7),(44,8),(45,9),(46,10),(47,11),(48,12),(49,13),(50,14);

INSERT INTO Organiser (id_partenaire, id_evenement, budget) VALUES
(1,1,5000),(2,1,3000),(3,1,0),
(2,2,8000),(6,2,12000),
(4,3,7000),(1,3,2000),(8,3,0),
(5,4,1500),(6,5,9000),(7,5,0),
(7,6,2000),(8,7,6000),(1,7,3000),
(9,8,2500),(10,9,1000),(2,9,0),
(1,10,4000),(2,10,2000),(3,10,1500),
(3,11,5000),(4,12,3000),(5,12,1000),
(5,13,7000),(6,14,2000),(7,14,0),
(8,15,3500),(9,16,1500),(10,17,4000),
(1,18,6000),(2,19,8000),(3,20,5000);
