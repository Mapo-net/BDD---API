import requests

#####CRUD ELEVE#######



def creer_eleve():
    print("Ajouter un nouvel élève")
    nom = input("Saisir le nom : ")
    age = int(input("Saisir l'âge : "))
    email = input("Saisir l'adresse mail : ")

    nouvel_eleve = {
    "nom": nom,
    "age": age,
     "email":email
 }
    reponse = requests.post("http://127.0.0.1:8000/eleve/", json=nouvel_eleve)
    nouvel_eleve = reponse.json()

    if reponse.status_code == 200 :
        print (" L'élève a bien été ajouté")
    else :
        print(f"Erreur CODE {reponse.status_code}")




def afficher_eleves():
    reponse = requests.get("http://127.0.0.1:8000/eleve/")
    eleves = reponse.json()
    print("\n--- Liste des élèves ---")
    for eleve in eleves:
        print(f"Nom : {eleve['nom']} | Âge : {eleve['age']} ans")




def modifier_eleve():
    print("\n--- Modifier un élève ---")
    id_eleve = int(input("Saisir l'ID de l'élève à modifier : "))
    nouveau_nom = (input("Saisir le nouveau nom : "))
    nouvel_age = int(input("Saisir le nouvel âge : "))
    nouveau_mail = (input("Saisir le nouveau mail : "))




    donnees_maj = {
        "nom": nouveau_nom ,
        "age": nouvel_age ,
        "email":nouveau_mail ,
    }


    reponse = requests.put(f"http://127.0.0.1:8000/eleve/{id_eleve}/", json=donnees_maj)
    if reponse.status_code == 200:
        print("Les informations de l'élève ont bien été modifié !")
    else:
        print(f"Erreur (Code {reponse.status_code})")




def supprimer_eleve():
    print("\n--- Supprimer un élève ---")
    id_eleve = int(input("Saisir l'ID de l'élève à supprimer : "))
    reponse = requests.delete(f"http://127.0.0.1:8000/eleve/{id_eleve}/")
    if reponse.status_code == 200:
        print("L'élève a été supprimé !")
    else:
        print(f"Erreur (Code {reponse.status_code})")




#####CRUD PROF#######


def creer_prof():
    print("\n--- Ajouter un nouveau professeur ---")
    nom = input("Saisir le nom : ")
    age = int(input("Saisir l'âge : "))
    email = input("Saisir l'adresse mail : ")




    nouveau_prof = {
        "nom": nom,
        "age": age,
        "email": email
    }
    reponse = requests.post("http://127.0.0.1:8000/prof/", json=nouveau_prof)




    if reponse.status_code == 200:
        print("Le professeur a bien été ajouté !")
    else:
        print(f"Erreur CODE {reponse.status_code}")




def afficher_profs():
    reponse = requests.get("http://127.0.0.1:8000/prof/")
    profs = reponse.json()
    print("\n--- Liste des professeurs ---")
    for prof in profs:
        print(f"Nom : {prof['nom']} | Âge : {prof['age']} ans")




def modifier_prof():
    print("\n--- Modifier un professeur ---")
    id_prof = int(input("Saisir l'ID du professeur à modifier : "))
    nouveau_nom = input("Saisir le nouveau nom : ")
    nouvel_age = int(input("Saisir le nouvel âge : "))
    nouveau_mail = input("Saisir le nouveau mail : ")




    donnees_maj = {
        "nom": nouveau_nom,
        "age": nouvel_age,
        "email": nouveau_mail
    }
   
    reponse = requests.put(f"http://127.0.0.1:8000/prof/{id_prof}", json=donnees_maj)
    if reponse.status_code == 200:
        print("Les informations du professeur ont bien été modifiées !")
    else:
        print(f"Erreur (Code {reponse.status_code})")




def supprimer_prof():
    print("\n--- Supprimer un professeur ---")
    id_prof = int(input("Saisir l'ID du professeur à supprimer : "))
    reponse = requests.delete(f"http://127.0.0.1:8000/prof/{id_prof}")
    if reponse.status_code == 200:
        print("Le professeur a été supprimé !")
    else:
        print(f"Erreur (Code {reponse.status_code})")


#####CRU NOTES########


def creer_note():
    print("\n--- Ajouter une note ---")
    id_eleve = int(input("Saisir l'ID de l'élève : "))
    nom_cours = input("Saisir le nom du cours : ")
    valeur_note = float(input("Saisir la note (ex: 15.5) : "))


    nouvelle_note = {
        "eleve_id": id_eleve,
        "cours": nom_cours,
        "note": valeur_note
    }
   
    reponse = requests.post("http://127.0.0.1:8000/notes/", json=nouvelle_note)


    if reponse.status_code == 200 or reponse.status_code == 201:
        print("La note a bien été ajoutée !")
    else:
        print(f"Erreur CODE {reponse.status_code}")


def afficher_notes():
    print("\n--- Consulter les notes d'un élève ---")
    id_eleve = int(input("Saisir l'ID de l'élève : "))
   
    reponse = requests.get(f"http://127.0.0.1:8000/notes/{id_eleve}")
   
    if reponse.status_code == 200:
        notes = reponse.json()
        print(f"\n--- Carnet de notes ---")
        for n in notes:


            matiere = n.get('nom', 'Matière inconnue')
            valeur = n.get('note', 'N/A')
            print(f"Matière : {matiere} | Note : {valeur}/20")
    else:
        print(f"Erreur (Code {reponse.status_code}) - Élève introuvable ou problème serveur.")


def modifier_note():
    print("\n--- Modifier une note ---")
    # Pour modifier une note précise, il faut généralement son propre ID dans la base de données
    id_note = int(input("Saisir l'ID de la note à modifier : "))
    nouvelle_valeur = float(input("Saisir la nouvelle note : "))


    donnees_maj = {
        "note": nouvelle_valeur
    }
   
    # On suppose que l'endpoint sera PUT /notes/{note_id}
    reponse = requests.put(f"http://127.0.0.1:8000/notes/{id_note}", json=donnees_maj)
   
    if reponse.status_code == 200:
        print("La note a bien été modifiée !")
    else:
        print(f"Erreur (Code {reponse.status_code})")


##### U DOSSIER ####


def modifier_dossier():
    print("\n--- Modifier un dossier ---")
    id_dossier = int(input("Saisir l'ID du dossier à modifier : "))
   
    # L'API exige ces 5 champs précis
    blame_travail = int(input("Saisir le nombre de blâmes de travail : "))
    blame_attitude = int(input("Saisir le nombre de blâmes d'attitude : "))
    id_eleve = int(input("Saisir l'ID de l'élève concerné : "))
    id_promotion = int(input("Saisir l'ID de la promotion : "))
    info = input("Saisir les informations complémentaires : ")


    donnees_maj = {
        "blame_travail": blame_travail,
        "blame_attitude": blame_attitude,
        "id_eleve": id_eleve,
        "id_promotion": id_promotion,
        "info": info
    }
   
    reponse = requests.put(f"http://127.0.0.1:8000/dossier/{id_dossier}", json=donnees_maj)
   
    if reponse.status_code == 200:
        print("Le dossier a bien été mis à jour !")
    else:
        print(f"Erreur (Code {reponse.status_code})")


##### CRUD COURS#####


def creer_cours():
    print("\n--- Ajouter une instance de cours ---")
    date_cours = input("Saisir la date du cours (ex: 2026-11-25) : ")
    id_cours = int(input("Saisir l'ID de la matière/du cours : "))
    id_prof = int(input("Saisir l'ID du professeur : "))


    nouveau_cours = {
        "date_cours": date_cours,
        "id_cours": id_cours,
        "id_prof": id_prof
    }
   
    reponse = requests.post("http://127.0.0.1:8000/cours/", json=nouveau_cours)


    if reponse.status_code == 200 or reponse.status_code == 201:
        print("L'instance de cours a bien été ajoutée !")
    else:
        print(f"Erreur CODE {reponse.status_code}")


def afficher_cours():
    reponse = requests.get("http://127.0.0.1:8000/cours/")
   
    if reponse.status_code == 200:
        liste_cours = reponse.json()
        print("\n--- Planning des cours ---")
        for c in liste_cours:
            print(f"Date : {c['date_cours']} | ID Cours : {c['id_cours']} | ID Prof : {c['id_prof']}")
    else:
        print(f"Erreur (Code {reponse.status_code}) lors de la récupération.")


def modifier_cours():
    print("\n--- Modifier une instance de cours ---")
    id_instance = int(input("Saisir l'ID de l'instance de cours à modifier : "))
    nouvelle_date = input("Saisir la nouvelle date (ex: 2026-11-25) : ")
    nouvel_id_cours = int(input("Saisir le nouvel ID du cours : "))
    nouvel_id_prof = int(input("Saisir le nouvel ID du professeur : "))


    donnees_maj = {
        "date_cours": nouvelle_date,
        "id_cours": nouvel_id_cours,
        "id_prof": nouvel_id_prof
    }
   
    reponse = requests.put(f"http://127.0.0.1:8000/cours/{id_instance}", json=donnees_maj)
   
    if reponse.status_code == 200:
        print("L'instance de cours a bien été modifiée !")
    else:
        print(f"Erreur (Code {reponse.status_code})")


def supprimer_cours():
    print("\n--- Supprimer une instance de cours ---")
    id_instance = int(input("Saisir l'ID de l'instance de cours à supprimer : "))
   
    reponse = requests.delete(f"http://127.0.0.1:8000/cours/{id_instance}")
   
    if reponse.status_code == 200:
        print("L'instance de cours a été supprimée !")
    else:
        print(f"Erreur (Code {reponse.status_code})")




##### CRUD INSTANCES DE COURS #####


def creer_cours():
    print("\n--- Ajouter une instance de cours ---")
    date_cours = input("Saisir la date du cours (ex: 2026-11-25) : ")
    id_cours = int(input("Saisir l'ID de la matière/du cours : "))
    id_prof = int(input("Saisir l'ID du professeur : "))


    nouveau_cours = {
        "date_cours": date_cours,
        "id_cours": id_cours,
        "id_prof": id_prof
    }
   
    reponse = requests.post("http://127.0.0.1:8000/cours/", json=nouveau_cours)


    if reponse.status_code == 200 or reponse.status_code == 201:
        print("L'instance de cours a bien été ajoutée !")
    else:
        print(f"Erreur CODE {reponse.status_code}")


def afficher_cours():
    reponse = requests.get("http://127.0.0.1:8000/cours/")
   
    if reponse.status_code == 200:
        liste_cours = reponse.json()
        print("\n--- Planning des cours ---")
        for c in liste_cours:
            print(f"Date : {c['date_cours']} | ID Cours : {c['id_cours']} | ID Prof : {c['id_prof']}")
    else:
        print(f"Erreur (Code {reponse.status_code}) lors de la récupération.")


def modifier_cours():
    print("\n--- Modifier une instance de cours ---")
    id_instance = int(input("Saisir l'ID de l'instance de cours à modifier : "))
    nouvelle_date = input("Saisir la nouvelle date (ex: 2026-11-25) : ")
    nouvel_id_cours = int(input("Saisir le nouvel ID du cours : "))
    nouvel_id_prof = int(input("Saisir le nouvel ID du professeur : "))


    donnees_maj = {
        "date_cours": nouvelle_date,
        "id_cours": nouvel_id_cours,
        "id_prof": nouvel_id_prof
    }
   
    reponse = requests.put(f"http://127.0.0.1:8000/cours/{id_instance}", json=donnees_maj)
   
    if reponse.status_code == 200:
        print("L'instance de cours a bien été modifiée !")
    else:
        print(f"Erreur (Code {reponse.status_code})")


def supprimer_cours():
    print("\n--- Supprimer une instance de cours ---")
    id_instance = int(input("Saisir l'ID de l'instance de cours à supprimer : "))
   
    reponse = requests.delete(f"http://127.0.0.1:8000/cours/{id_instance}")
   
    if reponse.status_code == 200:
        print("L'instance de cours a été supprimée !")
    else:
        print(f"Erreur (Code {reponse.status_code})")




##### MENU PRINCIPAL #######


choix = -1


while choix != 0:
    print("\n=== ADMINISTRATION DE L'ÉCOLE ===")
    print("1. Gérer les Élèves (CRUD)")
    print("2. Gérer les Professeurs (CRUD)")
    print("3. Gérer les Notes (CRU)")
    print("4. Gérer les Dossiers (U)")
    print("5. Gérer les Cours (CRUD)")
    print("0. Quitter")
    print("=================================")


    choix = int(input("Votre choix : "))


    # ------- SOUS-MENU ÉLÈVES -------
    if choix == 1:
        choixOperation = -1
        while choixOperation != 0:
            print("\n--- GESTION DES ÉLÈVES ---")
            print("1. Créer un nouvel élève")
            print("2. Afficher les élèves existants")
            print("3. Modifier un élève")
            print("4. Supprimer un élève")
            print("0. Retour")


            choixOperation = int(input("Votre choix : "))


            if choixOperation == 1:
                creer_eleve()
            elif choixOperation == 2:
                afficher_eleves()
            elif choixOperation == 3:
                modifier_eleve()
            elif choixOperation == 4:
                supprimer_eleve()


    # ------- SOUS-MENU PROFESSEURS -------
    elif choix == 2:
        choixOperation = -1
        while choixOperation != 0:
            print("\n--- GESTION DES PROFESSEURS ---")
            print("1. Créer un nouveau professeur")
            print("2. Afficher les professeurs existants")
            print("3. Modifier un professeur")
            print("4. Supprimer un professeur")
            print("0. Retour")


            choixOperation = int(input("Votre choix : "))


            if choixOperation == 1:
                creer_prof()
            elif choixOperation == 2:
                afficher_profs()
            elif choixOperation == 3:
                modifier_prof()
            elif choixOperation == 4:
                supprimer_prof()


    # ------- SOUS-MENU NOTES -------
    elif choix == 3:
        choixOperation = -1
        while choixOperation != 0:
            print("\n--- GESTION DES NOTES ---")
            print("1. Ajouter une note")
            print("2. Afficher les notes d'un élève")
            print("3. Modifier une note")
            print("0. Retour")


            choixOperation = int(input("Votre choix : "))


            if choixOperation == 1:
                creer_note()
            elif choixOperation == 2:
                afficher_notes()
            elif choixOperation == 3:
                modifier_note()


    # ------- SOUS-MENU DOSSIERS -------
    elif choix == 4:
        choixOperation = -1
        while choixOperation != 0:
            print("\n--- GESTION DES DOSSIERS ---")
            print("1. Modifier un dossier")
            print("0. Retour")


            choixOperation = int(input("Votre choix : "))


            if choixOperation == 1:
                modifier_dossier()


    # ------- SOUS-MENU COURS -------
    elif choix == 5:
        choixOperation = -1
        while choixOperation != 0:
            print("\n--- GESTION DES COURS ---")
            print("1. Ajouter un cours")
            print("2. Afficher les cours")
            print("3. Modifier un cours")
            print("4. Supprimer un cours")
            print("0. Retour")


            choixOperation = int(input("Votre choix : "))


            if choixOperation == 1:
                creer_cours()
            elif choixOperation == 2:
                afficher_cours()
            elif choixOperation == 3:
                modifier_cours()
            elif choixOperation == 4:
                supprimer_cours()
