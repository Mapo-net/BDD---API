import mysql.connector
from mysql.connector import Error as MySQLError
from fastapi import FastAPI, Body, HTTPException

app = FastAPI()

# Fonction utilitaire pour créer la connexion à la BDD
def get_db_connection():
    try:
        connection = mysql.connector.connect(
        host='localhost',
        database='M_Pouillaude__B_Noufel__A_Elfeddi__N_Hamza__A_Aghani',
        user='root',
        password=''
        )

        if connection.is_connected():
            print( connection.cursor(buffered=True))
            return connection
        
    except MySQLError as e:
        print("Erreur lors de la connexion à MySQL :", e)


########################################## GET #########################################


@app.get("/eleve/")
def get_eleves():

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""
                   SELECT nom, age 
                   FROM Eleve
                   """)
    eleves = cursor.fetchall()

    cursor.close()
    connection.close()

    return eleves



@app.get("/eleve/{id}")
def get_eleve(id: int):

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""
                    SELECT id, nom, email, age 
                    FROM Eleve
                    """) 
    eleve = cursor.fetchall()

    cursor.close()
    connection.close()
    
    for ligne in eleve:
        if ligne["id"] == id:
            return ligne
        
    raise HTTPException(status_code=404, detail="Eleve non trouvé")



@app.get("/notes/{eleve_id}")
def get_user(eleve_id: int):

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""
                    SELECT Dossier.id_eleve, Note.note, Cours.nom, Eleve.nom
                    FROM Note 
                    JOIN Dossier ON Dossier.id=Note.id_dossier
                    JOIN Eleve ON Eleve.id=Dossier.id_eleve
                    JOIN Cours ON Cours.id=Note.id_cours
                    """)
    eleve = cursor.fetchall()
    notes = []
    
    cursor.close()
    connection.close()

    for ligne in eleve:
        if ligne["id_eleve"] == eleve_id:
            notes.append(ligne)
    
    
    return eleve



@app.get("/specialites/{id}/cours")
def get_cours_specialite(id: int):
    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""
                    SELECT Specialite.id, Cours.nom
                    FROM Cours 
                    JOIN Specialite ON Specialite.id = Cours.id_specialite
                    """)
    cours_specialite = cursor.fetchall()
    cours = []

    cursor.close()
    connection.close()

    for ligne in cours_specialite:
        if ligne["id"] == id:
            cours.append(ligne)

    return cours


@app.get("/specialites/{id}/promotions")
def get_promotions_specialite(id: int):
    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""
                   SELECT Specialite.id AS specialite_id, Specialite.nom, Promotion.id AS promotion_id, Promotion.annee
                   FROM Promotion
                   JOIN Specialite ON Specialite.id = Promotion.id_specialite
                     """)
    promotion_specialite = cursor.fetchall()
    promotion = []

    cursor.close()
    connection.close()

    for ligne in promotion_specialite:
        if ligne["specialite_id"] == id:
            promotion.append(ligne)

    return promotion


@app.get("/eleve_avertis")
def get_eleves_avertis():

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""
                   SELECT Eleve.nom, Eleve.age, Dossier.id, Dossier.blame_travail, Dossier.blame_attitude, Dossier.info
                   FROM Dossier
                   JOIN Eleve ON Dossier.id_eleve = Eleve.id
                   """)
    lignes = cursor.fetchall()
    
    cursor.close()
    connection.close()

    avertis = []
    for ligne in lignes:
        if ligne["blame_travail"] == True or ligne["blame_attitude"] == True :
            avertis.append(ligne)

    return avertis



@app.get("/eleve_bonne_notes")
def get_eleves_bonne_notes():

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""
                   SELECT Eleve.id AS eleve_id, Eleve.nom AS nom_eleve, Eleve.email, Eleve.age, Note.note
                   FROM Note
                   JOIN Dossier ON Note.id_dossier = Dossier.id
                   JOIN Eleve ON Dossier.id_eleve = Eleve.id
                   """)
    lignes = cursor.fetchall()

    cursor.close()
    connection.close()

    # Regrouper les notes par élève
    notes_par_eleve = {}
    infos_eleve = {}

    for ligne in lignes:
        eid = ligne["eleve_id"]
        notes_par_eleve.setdefault(eid, []).append(ligne["note"])
        if eid not in infos_eleve:
            infos_eleve[eid] = {
                "id": eid,
                "nom": ligne["nom_eleve"],
                "email": ligne["email"],
                "age": ligne["age"],
            }

    # Calcul des moyennes et filtrage > 12
    resultats = []
    for eid, notes in notes_par_eleve.items():
        moyenne = sum(notes) / len(notes)
        if moyenne > 12:
            data = infos_eleve[eid].copy()
            data["moyenne"] = moyenne
            resultats.append(data)

    # Tri décroissant par moyenne
    resultats.sort(key=lambda x: x["moyenne"], reverse=True)

    return resultats



@app.get("/prof/severe")
def get_prof_severe():

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""
                   SELECT Prof.id AS prof_id, Prof.nom AS nom_prof, Prof.email, Prof.age, Note.note
                   FROM Note
                   JOIN Prof ON Note.id_prof = Prof.id
                   """)
    lignes = cursor.fetchall()

    cursor.close()
    connection.close()

    notes_par_prof = {}
    infos_prof = {}

    for ligne in lignes:
        pid = ligne["prof_id"]
        notes_par_prof.setdefault(pid, []).append(ligne["note"])
        if pid not in infos_prof:
            infos_prof[pid] = {
                "id": pid,
                "nom": ligne["nom_prof"],
                "email": ligne["email"],
                "age": ligne["age"],
            }

    resultats = []
    for pid, notes in notes_par_prof.items():
        moyenne = sum(notes) / len(notes)
        if moyenne < 8:
            data = infos_prof[pid].copy()
            data["moyenne"] = moyenne
            resultats.append(data)

    # Du plus sévère (moyenne la plus petite) au moins sévère
    resultats.sort(key=lambda x: x["moyenne"])

    return resultats



@app.get("/eleve_absence/{id}")
def get_absence_eleve(id: int):

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""
                    SELECT Eleve.id AS eleve_id, Eleve.nom AS nom_eleve, Dossier.id AS Dossier_id, Absence.id_cours_date, Absence.retard, Absence.justificatif, Cours_Date.id_cours, Cours_Date.date_cours
                    FROM Absence
                    JOIN Dossier ON Absence.id_dossier = Dossier.id
                    JOIN Eleve ON Dossier.id_eleve = Eleve.id
                    JOIN Cours_Date ON Absence.id_cours_date = Cours_Date.id;
                    """)
    lignes = cursor.fetchall()

    cursor.close()
    connection.close()

    absences_eleve = []
    for ligne in lignes:
        if ligne["eleve_id"] == id:
            absences_eleve.append(ligne)

    if absences_eleve == []:
        raise HTTPException(status_code=404, detail="Eleve sans absence ou inexistant")

    total_minutes = sum(l["retard"] for l in absences_eleve)
    total_heures = total_minutes / 60  # si 'retard' est en minutes

    return {
        "eleve_id": id,
        "nom": absences_eleve[0]["nom_eleve"],
        "total_heures_absence": total_heures,
        "details": absences_eleve
    }


@app.get("/note/")
def get_notes(param:str): #ici le parametre est obligatoire

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    requette_page7 = """
        SELECT
            Eleve.nom AS nomEleve,
            Prof.nom AS nomProf,
            Promotion.annee AS promotion,
            Cours.nom AS cours,
            Note.note AS note
        FROM Note
        INNER JOIN Dossier ON Note.id_dossier = Dossier.id
        INNER JOIN Eleve ON Dossier.id_eleve = Eleve.id
        INNER JOIN Promotion ON Dossier.id_promotion = Promotion.id
        INNER JOIN Cours ON Note.id_cours = Cours.id
        INNER JOIN Prof ON Note.id_prof = Prof.id
    """
   
    #je recup toute les données
    cursor.execute(requette_page7)
    note = cursor.fetchall()

    cursor.close()
    connection.close()

    resultat_final = {}

    for ligne in note: #pour chaque ligne recup avec la requete
       
       
        if param == "eleve":
            cle = ligne["nomEleve"]
        elif param == "prof":
            cle = ligne["nomProf"]
        elif param == "cours":
            cle = ligne["cours"]
        elif param == "promotion":
            cle = ligne["promotion"]
        else:
            raise HTTPException(status_code=400, detail="Paramètre 'par' invalide.")#pour url non valide


       
        if cle not in resultat_final:
            resultat_final[cle] = []#si c'est la premiere premiere fois qu'on croise la cle (c'est la donné du parametre ex : jean dupont dans pro est une cle si on a choisi prof comme parametre )


        resultat_final[cle].append({
            "nomEleve": ligne["nomEleve"],
            "nomProf": ligne["nomProf"],
            "promotion": ligne["promotion"],
            "cours": ligne["cours"],
            "note": ligne["note"]
        })#formation du resultat


    return resultat_final















######################################## Partie interface admin #########################################
############################################# CRUD Élève ################################################



@app.post("/eleve/")
def create_eleve(data: dict = Body(...)):

    connection = get_db_connection()
    cursor = connection.cursor()

    cursor.execute(
        "INSERT INTO eleve (nom, age, email) VALUES (%s, %s, %s)",
        (data["nom"], data["age"], data["email"])
    )
    connection.commit()

    cursor.close()
    connection.close()
    return {"message": "Élève ajouté avec succès", "eleve": data}




@app.put("/eleve/{eleve_id}")
def update_eleve(eleve_id: int, data: dict = Body(...)):

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)
    
    cursor.execute("""UPDATE eleve
                    SET nom = %s, age = %s, email = %s
                    WHERE id = %s""",
                    (data["nom"], data["age"], data["email"], eleve_id))
    connection.commit()
    
    cursor.close()
    connection.close()
    return {"message": "Élève mis à jour avec succès", "eleve": data}




@app.delete("/eleve/{eleve_id}")
def delete_eleve(eleve_id: int):

    connection = get_db_connection()
    cursor = connection.cursor()

    cursor.execute("DELETE FROM eleve WHERE id = %s", (eleve_id,))
    connection.commit()

    cursor.close()
    connection.close()
    return {"message": "Élève supprimé avec succès"}






############################################# CRUD Prof ################################################




@app.post("/prof/")
def create_prof(data: dict = Body(...)):

    connection = get_db_connection()
    cursor = connection.cursor()

    cursor.execute(
        "INSERT INTO prof (nom, age, email) VALUES (%s, %s, %s)",
        (data["nom"], data["age"], data["email"])
    )
    connection.commit()

    cursor.close()
    connection.close()
    return {"message": "Professeur ajouté avec succès", "professeur": data}




@app.get("/prof/")
def get_prof():

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("SELECT nom, age, email FROM prof")
    prof = cursor.fetchall()

    cursor.close()
    connection.close()
    return prof




@app.put("/prof/{prof_id}")
def update_prof(prof_id: int, data: dict = Body(...)):

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""UPDATE prof
                    SET nom = %s, age = %s, email = %s
                    WHERE id = %s""",
                    (data["nom"], data["age"], data["email"], prof_id))
    connection.commit()

    cursor.close()
    connection.close()
    return {"message": "Professeur mis à jour avec succès", "professeur": data}




@app.delete("/prof/{prof_id}")
def delete_prof(prof_id: int):

    connection = get_db_connection()
    cursor = connection.cursor()

    cursor.execute("DELETE FROM prof WHERE id = %s", (prof_id,))
    connection.commit()

    cursor.close()
    connection.close()
    return {"message": "Professeur supprimé avec succès"}




############################################# CRU Note ################################################



@app.post("/note/")
def create_note(data: dict = Body(...)):
    
    connection = get_db_connection()
    cursor = connection.cursor()
    
    cursor.execute(
        "INSERT INTO note (note, id_dossier, id_cours, id_prof) VALUES (%s, %s, %s, %s)",
        (data["note"], data["id_dossier"], data["id_cours"], data["id_prof"])
    )
    connection.commit()

    cursor.close()
    connection.close()
    return {"message": "Note ajoutée avec succès", "note": data}



@app.get("/notes/")
def get_notes():

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("SELECT note, id_dossier, id_cours, id_prof FROM note")
    note = cursor.fetchall()

    cursor.close()
    connection.close()
    return note




@app.put("/note/{note_id}")
def update_note(note_id: int, data: dict = Body(...)):

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""UPDATE note
                    SET note = %s, id_dossier = %s, id_cours = %s, id_prof = %s
                    WHERE id = %s""",
                    (data["note"], data["id_dossier"], data["id_cours"], data["id_prof"], note_id))
    connection.commit()

    cursor.close()
    connection.close()
    return {"message": "Note mise à jour avec succès", "note": data}






############################################# U Dossier ################################################



@app.put("/dossier/{dossier_id}")
def update_dossier(dossier_id: int, data: dict = Body(...)):

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""UPDATE dossier
                    SET blame_travail = %s, blame_attitude = %s, id_eleve = %s, id_promotion = %s, info = %s
                    WHERE id = %s""",
                    (data["blame_travail"], data["blame_attitude"], data["id_eleve"], data["id_promotion"], data["info"], dossier_id))
    connection.commit()

    cursor.close()
    connection.close()
    return {"message": "Dossier mis à jour avec succès", "dossier": data}



############################################### CRUD Instance de cours ###################################################



@app.post("/cours/")
def create_cours(data: dict = Body(...)):  

    connection = get_db_connection()
    cursor = connection.cursor()

    cursor.execute(
        "INSERT INTO cours_date (date_cours, id_cours, id_prof) VALUES (%s, %s, %s)",
        (data["date_cours"], data["id_cours"], data["id_prof"])
    )
    connection.commit()

    cursor.close()
    connection.close()
    return {"message": "Cours ajouté avec succès", "cours": data}



@app.get("/cours/")
def get_cours():

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("SELECT date_cours, id_cours, id_prof FROM cours_date")
    cours = cursor.fetchall()

    cursor.close()
    connection.close()
    return cours



@app.put("/cours/{cours_id}")  
def update_cours(cours_id: int, data: dict = Body(...)):

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""UPDATE cours_date
                    SET date_cours = %s, id_cours = %s, id_prof = %s
                    WHERE id = %s""",
                    (data["date_cours"], data["id_cours"], data["id_prof"], cours_id))
    connection.commit()

    cursor.close()
    connection.close()
    return {"message": "Cours mis à jour avec succès", "cours": data}



@app.delete("/cours/{cours_id}")
def delete_cours(cours_id: int):

    connection = get_db_connection()
    cursor = connection.cursor()

    cursor.execute("DELETE FROM cours_date WHERE id = %s", (cours_id,))
    connection.commit()

    cursor.close()
    connection.close()
    return {"message": "Cours supprimé avec succès"}


################################### fonctionnalité supppplementaire #####################################




@app.get("/evenement/{evenement_id}/participants")
def get_participants_evenement(evenement_id: int):
    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)
    cursor.execute("""
        SELECT Participer.id_evenement, Eleve.id, Eleve.nom, Eleve.age, Eleve.email, evenement.nom as event
        FROM Participer
        INNER JOIN Eleve ON Participer.id_eleve = Eleve.id
        INNER JOIN evenement ON Participer.id_evenement = evenement.id
    """)
    participations = cursor.fetchall()
    cursor.close()
    connection.close()

    participants = []
    
    for ligne in participations:
        if ligne["id_evenement"] == evenement_id:
            nom_event = ligne["event"]
            participants.append({ "id": ligne["id"], "nom": ligne["nom"], "age": ligne["age"],"email": ligne["email"]})

    return {"id_evenement": evenement_id, "evenement": nom_event, "participants": participants}



@app.get("/evenement/budget_total/")
def get_budget_evenements():
    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)
    
    cursor.execute("""
        SELECT Evenement.nom AS nom, Organiser.budget
        FROM Organiser
        INNER JOIN Evenement ON Organiser.id_evenement = Evenement.id
    """)
    tous_budgets = cursor.fetchall()
    cursor.close()
    connection.close()

    budget_par_evenement = {}
    
    for ligne in tous_budgets:
        nom_event = ligne["nom"]
        budget = ligne["budget"]
        
        if nom_event not in budget_par_evenement:
            budget_par_evenement[nom_event] = 0
            
        budget_par_evenement[nom_event] += float(budget)

    return budget_par_evenement



#################################### CRUD Événement #####################################



#ajouter des valeurs
@app.post("/evenement/")
def create_evenement(data: dict = Body(...)):

    connection = get_db_connection()
    cursor = connection.cursor()

    cursor.execute(
        "INSERT INTO Evenement (nom, type_evenement, date_evenement, lieu, max_participants) VALUES (%s, %s, %s, %s, %s)",
        (data["nom"], data["type_evenement"], data["date_evenement"], data["lieu"], data["max_participants"])
    )
    connection.commit()

    cursor.close()
    connection.close()
    return {"message": "Événement ajouté avec succès", "evenement": data}



#obtenir des valeurs de evenement
@app.get("/evenement/")
def get_evenements():

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("SELECT id, nom, type_evenement, date_evenement, lieu, max_participants FROM Evenement")
    evenements = cursor.fetchall()

    cursor.close()
    connection.close()
    return evenements



#update les valeur de evenement
@app.put("/evenement/{evenement_id}")
def update_evenement(evenement_id: int, data: dict = Body(...)):

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cursor.execute("""UPDATE Evenement
                    SET nom = %s, type_evenement = %s, date_evenement = %s, lieu = %s, max_participants = %s
                    WHERE id = %s""",
                    (data["nom"], data["type_evenement"], data["date_evenement"], data["lieu"], data["max_participants"], evenement_id))
    connection.commit()

    cursor.close()
    connection.close()
    return {"message": "Événement mis à jour avec succès", "evenement": data}



#supp des evenement 
@app.delete("/evenement/{evenement_id}")
def delete_evenement(evenement_id: int):
    
    connection = get_db_connection()
    cursor = connection.cursor()
    
    cursor.execute("DELETE FROM Evenement WHERE id = %s", (evenement_id,))
    connection.commit()
    
    cursor.close()
    connection.close()
    return {"message": "Événement supprimé avec succès"}