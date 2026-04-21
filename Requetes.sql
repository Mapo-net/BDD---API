
-- requêtes 1
--
-- Liste de tous les élèves (nom et âge)
-- Liste de tous les élèves (nom et âge) de plus de 18 ans
-- Liste des notes d’un cours précis (id) inférieur à 10
-- Liste des élèves (nom) avec leur dossier (infos et avertissements)
-- Liste de toutes les absences (durée et justificatif) avec l’élève (nom) et le cours (nom)
-- Liste des notes d’un seul élève (condition sur le nom) avec le cours (nom du cours) et le prof (nom du prof) correspondant


SELECT nom, age FROM Eleve;


SELECT nom, age FROM Eleve WHERE age>18 ;


SELECT Note.note, Cours.nom FROM Note JOIN Cours ON Cours.id=Note.id_cours
WHERE Cours.id = 2 AND Note.note < 10 ;


SELECT Eleve.nom, Dossier.info, Dossier.blame_attitude, Dossier.blame_travail FROM Eleve
JOIN Dossier ON Dossier.id_eleve=Eleve.id;


SELECT Eleve.nom, Cours.nom , Absence.retard, Absence.justificatif FROM Absence
JOIN Dossier ON Dossier.id = Absence.id_dossier
JOIN Eleve ON Eleve.id = Dossier.id_eleve
JOIN Cours_Date ON Cours_Date.id = Absence.id_cours_date
JOIN Cours ON Cours.id = Cours_Date.id_cours;


SELECT Eleve.nom, Cours.nom, Prof.nom, Note.note FROM Eleve
JOIN Dossier ON Dossier.id_eleve = Eleve.id
JOIN Note ON Note.id_dossier = Dossier.id
JOIN Cours ON Cours.id = Note.id_cours
JOIN Prof ON Prof.id = Note.id_cours
WHERE Eleve.nom = "Lucas Martin" ;



-- requêtes 2
--
-- Durée moyenne des absences
-- Durée moyenne des absences avec et sans justificatif
-- Durée totale des absences de chaque élève (nom) triés dans l’ordre croissant
-- Moyenne des notes de chaque cours (nom) NULL si pas de note
-- Liste des moyennes de chaque élève (nom), dans chaque cours (nom)
-- Liste des moyennes supérieurs à 10 de chaque élève (nom), dans chaque cours (nom)


dans l’ordre décroissant
SELECT AVG(Absence.retard) as moyenne_absence FROM Absence;


SELECT AVG(Absence.retard) as moyenne_absence, Absence.justificatif FROM Absence
GROUP BY Absence.justificatif;


SELECT Eleve.nom, SUM(Absence.retard) as somme_absence FROM Absence
JOIN Dossier ON Dossier.id = Absence.id_dossier
JOIN Eleve ON Eleve.id = Dossier.id_eleve
GROUP BY Eleve.nom
ORDER BY SUM(Absence.retard) ASC;


SELECT Cours.nom, AVG(Note.note) AS “moyenne” FROM Note
RIGHT JOIN Cours ON Cours.id = Note.id_cours
GROUP BY Cours.nom;


SELECT Eleve.nom, AVG(Note.note) AS "moyenne", Cours.nom AS "cours" FROM Eleve
JOIN Dossier ON Dossier.id_eleve = Eleve.id
JOIN Note ON Note.id_dossier = Dossier.id
JOIN Cours ON Cours.id = Note.id_cours
GROUP BY Eleve.nom, Cours.nom;


SELECT Eleve.nom, AVG(Note.note) as note_moyenne, Cours.nom FROM Eleve
JOIN Dossier ON Dossier.id_eleve = Eleve.id
JOIN Note ON Note.id_dossier = Dossier.id
JOIN Cours ON Cours.id = Note.id_cours
GROUP BY Eleve.nom, Cours.nom
HAVING AVG(Note.note) > 10
ORDER BY AVG(Note.note) DESC;




-- requêtes 3
--
-- Utiliser des sous requêtes pour les demandes suivantes :
-- Nombre d'élèves qui ont plus de 60 minutes d’absence
-- Liste des matières ayant une moyenne supérieure à la moyenne des notes globales
-- Répartition des étudiants par spécialité


SELECT COUNT(*) AS nbr_eleve 
FROM (
    SELECT id_dossier 
    FROM Absence
    GROUP BY id_dossier
    HAVING SUM(retard) > 60
) AS eleves_absents;


SELECT Cours.nom AS "cours", ROUND(AVG(Note.note),2) AS "moyenne" FROM Note
JOIN Cours ON Cours.id = Note.id_cours
GROUP BY Cours.nom
HAVING AVG(Note.note) > (
    SELECT AVG(Note.note) FROM Note 
    );


SELECT Specialite.nom AS "spécialité",CONCAT(CAST((COUNT(Dossier.id) * 100.0 / (
    SELECT COUNT(Dossier.id) FROM Dossier JOIN Promotion ON Dossier.id_promotion = Promotion.id WHERE Promotion.id_specialite IS NOT NULL
    )) AS DECIMAL(5,2)), ' %') AS "répartition"
FROM Specialite
JOIN Promotion ON Specialite.id = Promotion.id_specialite
JOIN Dossier ON Promotion.id = Dossier.id_promotion
GROUP BY Specialite.nom;


-- procédure
--
-- Créer une procédure permettant de classer les étudiants en fonctions de leurs notes, leur assiduité et leurs avertissement en attribuant une note de 1 à 10
-- +5 si moyenne > 15
-- +3 si moyenne > 12
-- +2 si moyenne > 10
-- +1 si moyenne > 8
-- -2 si moyenne < 5
-- +5 si absence < 120
-- +3 si absence < 240
-- +2 si absence < 480
-- +1 si absence < 720
-- -2 si absence > 1080



DELIMITER //

DROP PROCEDURE IF EXISTS classement //

CREATE PROCEDURE classement()
BEGIN 
    -- Déclaration des variables qui vont stocker les données du curseur
    DECLARE v_nom VARCHAR(100);
    DECLARE v_moyenne FLOAT;
    DECLARE v_absence INT;
    DECLARE v_avertissement INT;
    
    DECLARE v_note_finale INT;
    DECLARE fini INT DEFAULT 0;

    DECLARE curseur_etudiants CURSOR FOR 
        SELECT 
            Eleve.nom,
            IFNULL((SELECT AVG(Note.note) FROM Note JOIN Dossier ON Note.id_dossier = Dossier.id WHERE Dossier.id_eleve = Eleve.id), 0) AS moyenne,
            IFNULL((SELECT SUM(Absence.retard) FROM Absence JOIN Dossier ON Absence.id_dossier = Dossier.id WHERE Dossier.id_eleve = Eleve.id), 0) AS absences,
            IFNULL((SELECT MAX(Dossier.blame_travail OR Dossier.blame_attitude) FROM Dossier WHERE Dossier.id_eleve = Eleve.id), 0) AS avertissement
        FROM Eleve;

    -- Gestion d'erreur : Fin de la liste 
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fini = 1;

    -- Création de la table temporaire 
    CREATE TEMPORARY TABLE IF NOT EXISTS temp_classement (
        etudiant VARCHAR(100),
        note INT
    );
    TRUNCATE TABLE temp_classement; 

    -- Ouverture du curseur
    OPEN curseur_etudiants;

    read_loop: LOOP
        FETCH curseur_etudiants INTO v_nom, v_moyenne, v_absence, v_avertissement;

        IF fini THEN
            LEAVE read_loop;
        END IF;

        SET v_note_finale = 0;

        -- MOYENNE
        IF v_moyenne > 15 THEN SET v_note_finale = v_note_finale + 5;
        ELSEIF v_moyenne > 12 THEN SET v_note_finale = v_note_finale + 3;
        ELSEIF v_moyenne > 10 THEN SET v_note_finale = v_note_finale + 2;
        ELSEIF v_moyenne > 8 THEN SET v_note_finale = v_note_finale + 1;
        ELSEIF v_moyenne < 5 THEN SET v_note_finale = v_note_finale - 2;
        END IF;

        -- ASSIDUITÉ (ABSENCE)
        IF v_absence < 120 THEN SET v_note_finale = v_note_finale + 5;
        ELSEIF v_absence < 240 THEN SET v_note_finale = v_note_finale + 3;
        ELSEIF v_absence < 480 THEN SET v_note_finale = v_note_finale + 2;
        ELSEIF v_absence < 720 THEN SET v_note_finale = v_note_finale + 1;
        ELSEIF v_absence > 1080 THEN SET v_note_finale = v_note_finale - 2;
        END IF;

        -- AVERTISSEMENTS (blâme travail ou attitude)
        IF v_avertissement = 1 THEN SET v_note_finale = v_note_finale - 2;
        END IF;

        IF v_note_finale > 10 THEN SET v_note_finale = 10; END IF;
        IF v_note_finale < 1 THEN SET v_note_finale = 1; END IF;

        INSERT INTO temp_classement (etudiant, note)
        VALUES (v_nom, v_note_finale);
        
    END LOOP;

    -- Fermeture du curseur
    CLOSE curseur_etudiants;

    SELECT * FROM temp_classement ORDER BY note DESC, etudiant ASC;
    DROP TEMPORARY TABLE temp_classement;

END //

DELIMITER ;


CALL classement();


-- triggers
--
-- Gérer les cas suivants avec des déclencheurs :
-- Quand un étudiant est ajouté, créer automatiquement un dossier lié à celui-ci (Le champ info contient “mineur" si l’étudiant ajouté a moins de 18 ans)
-- Quand un prof est supprimé, mettre toutes les notes données par ce prof à 10
-- Quand une note est modifiée, si la précédente était supérieure à la nouvelle on garde la précédente

DELIMITER //

CREATE TRIGGER après_insertion_Eleve
AFTER INSERT ON Eleve
FOR EACH ROW
BEGIN
 IF NEW.age <18 THEN
INSERT INTO Dossier (id_eleve, id_promotion,info) 
VALUES (NEW.id, 1, 'mineur');
ELSE 
INSERT INTO Dossier (id_eleve, id_promotion) 
VALUES (NEW.id, 1);

 END IF;
END;
//
DELIMITER ;

DELIMITER //

CREATE TRIGGER avant_suppression_prof
BEFORE DELETE ON Prof
FOR EACH ROW
BEGIN
    UPDATE Note 
    SET note = 10 
    WHERE id_prof = OLD.id;
END;
//
DELIMITER ;

DELIMITER //

CREATE TRIGGER garde_meilleure_note
BEFORE UPDATE ON Note
FOR EACH ROW
BEGIN
    IF NEW.note < OLD.note THEN
        SET NEW.note = OLD.note;
    END IF;
END;

//
DELIMITER ;



-- Fonctionnalité supplémentaire 
-- trigger si le seul partenaire d'un évènement qui n'est pas encore arrivé est supprimé alors delete evenement

DELIMITER //

CREATE TRIGGER apres_delete_organiser
AFTER DELETE ON Organiser
FOR EACH ROW
BEGIN
    DECLARE nb_partenaire INT;
    DECLARE date_event DATE;

    SELECT COUNT(*) INTO nb_partenaire
    FROM Organiser
    WHERE id_evenement = OLD.id_evenement AND id_partenaire IS NOT NULL;

    SELECT date_evenement INTO date_event
    FROM Evenement
    WHERE id = OLD.id_evenement;

    IF nb_partenaire = 0 AND date_event > CURDATE() THEN
        DELETE FROM Evenement
        WHERE id = OLD.id_evenement;
    END IF;

END;
//

DELIMITER ;

-- trigger pour Participer empêche de dépasser le nombre max de participants

DELIMITER //

CREATE TRIGGER avant_insert_participer
BEFORE INSERT ON Participer
FOR EACH ROW
BEGIN
    DECLARE nb_participants INT;
    DECLARE max_places INT;

    SELECT COUNT(*) INTO nb_participants
    FROM Participer
    WHERE id_evenement = NEW.id_evenement;

    SELECT max_participants INTO max_places
    FROM Evenement
    WHERE id = NEW.id_evenement;

    IF nb_participants >= max_places THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Nombre maximum de participants atteint';
    END IF;
END;
//

DELIMITER ;

-- procédure stocker de l'affichage du budget pour chaque évènement

DELIMITER //

CREATE PROCEDURE Budget_Evenements()
BEGIN
    SELECT 
        Evenement.nom,
        Evenement.date_evenement,
        SUM(Organiser.budget) AS budget_total
    FROM Evenement
    JOIN Organiser ON Evenement.id = Organiser.id_evenement
    GROUP BY Evenement.date_evenement, Evenement.nom
    ORDER BY budget_total DESC;
END;
//

DELIMITER ;

CALL Budget_Evenements();

-- une requete sur le buget d'un evenement diviser par élève avec le nombre d'élève qui participe 
SELECT Evenement.nom, COUNT(Participer.id_eleve) AS nb_eleves, ROUND( SUM(Organiser.budget)/ COUNT(Participer.id_eleve), 2 )AS budget_par_eleve
FROM Evenement
JOIN Organiser ON Evenement.id = Organiser.id_evenement
JOIN Participer ON Evenement.id = Participer.id_evenement
WHERE Evenement.id = 3;

-- une requete sur le pourcentage du budget par entreprise pour un évènement avec le nom de l'évènement

SELECT Partenaire.nom,((Organiser.budget / total.total_budget) * 100) AS pourcentage
FROM Organiser
JOIN Partenaire ON Organiser.id_partenaire = Partenaire.id
JOIN (
    SELECT SUM(budget) AS total_budget
    FROM Organiser
    WHERE Organiser.id_evenement = 2
) AS total 
WHERE Organiser.id_evenement = 2;