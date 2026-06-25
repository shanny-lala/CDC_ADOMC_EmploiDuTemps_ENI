import json
import random

# Groupes réels de l'ENI (fournis par l'utilisateur)
groupes_raw = [
    {"nom": "IG G1", "niveau": "L1/L2/L3", "filiere": "IG"},
    {"nom": "IG G2", "niveau": "L1/L2/L3", "filiere": "IG"},
    {"nom": "SR G1", "niveau": "L1/L2/L3", "filiere": "SR"},
    {"nom": "SR G2", "niveau": "L1/L2/L3", "filiere": "SR"},
    {"nom": "GB G1", "niveau": "L1/L2/L3", "filiere": "GB"},
    {"nom": "GB G2", "niveau": "L1/L2/L3", "filiere": "GB"},
    {"nom": "ASI M1", "niveau": "M1", "filiere": "ASI"},
    {"nom": "ASI M2", "niveau": "M2", "filiere": "ASI"},
    {"nom": "MDI", "niveau": "M1/M2", "filiere": "MDI"},
    {"nom": "M1 IA", "niveau": "M1", "filiere": "IA"},
    {"nom": "M2 IA", "niveau": "M2", "filiere": "IA"},
]

groupes = []
for i, g in enumerate(groupes_raw):
    groupes.append({
        "id": f"g{i+1}",
        "nom": g["nom"],
        "niveau": g["niveau"].split("/")[0], # Prend le premier niveau si plusieurs
        "filiere": g["filiere"],
        "effectif": random.randint(25, 60),
        "semestre": 1
    })

# Enseignants réels de l'ENI
enseignants_raw = [
    ("MAHATODY", "Thomas", "Docteur HDR"),
    ("RABETAFIKA", "Louis Haja", "Maître de Conférences"),
    ("RALAIVAO", "Jean Christian", "Assistant GB"),
    ("SIAKA", "", "Assistant SR"),
    ("GILANTE", "Gesazafy", "Assistant IG"),
    ("RAKOTOASIMBAHOAKA", "Antsa Cyprienna", "Docteur"),
    ("TAREHY", "Brice Evrard", "Docteur"),
    ("RANDRIANOMENJANAHARY", "Ferdinand", "Assistant"),
    ("RAZAFIMAHATRATRA", "Hajarisena", "Docteur"),
    ("RATOVONDRAHONA", "Josué", "Doctorant"),
    ("DIMBISOA", "William Germain", "Docteur"),
    ("RAZAFINDRAIBE", "Marolahy Alix", "Doctorant"),
    ("RATIANANTITRA", "Volatiana Marielle", "Docteur"),
    ("RAZAFINDRAMONJA", "Clément Aubert", "Assistant"),
    ("RAKOTOASIMBAHOAKA", "Cyprien Robert", "Maître de Conférences"),
    ("RAFAMANTANANTSOA", "Fontaine", "Professeur"),
    ("RAZAFINDRANDRIATSIMANIRY", "Marie Dieudonné Michel", "Maître de Conférences"),
    ("RAMAMONJISOA", "Bertin Olivier", "Professeur Titulaire"),
    ("RATIARISON", "Venot", "Maître de Conférences"),
]

dispos = [
    {"jour": "Lundi",    "heures": [7, 9, 11, 14, 16]},
    {"jour": "Mardi",    "heures": [7, 9, 11, 14, 16]},
    {"jour": "Mercredi", "heures": [7, 9, 11, 14, 16]},
    {"jour": "Jeudi",    "heures": [7, 9, 11, 14, 16]},
    {"jour": "Vendredi", "heures": [7, 9, 11, 14, 16]}
]

enseignants = []
for i, e in enumerate(enseignants_raw):
    enseignants.append({
        "id": f"e{i+1}",
        "nom": e[0],
        "prenom": e[1],
        "departement": e[2],
        "heures_max": 20,
        "disponibilites": dispos
    })

# Salles réelles de l'ENI
salles_raw = ["001", "007", "008", "012", "102", "106", "112", "210"]
salles = []
for i, s in enumerate(salles_raw):
    salles.append({
        "id": f"s{i+1}",
        "nom": s,
        "capacite": 50,
        "type": random.choice(["CM", "TD", "TP"]),
        "equipements": ["projecteur", "tableau"],
        "disponible": True
    })

# Matières (Informatique standards pour faire tourner le solveur)
matieres = [
    {"id": "m1",  "nom": "Algorithmique",           "code": "ALGO",  "volume_cm": 4, "volume_td": 4, "volume_tp": 2},
    {"id": "m2",  "nom": "Base de données",         "code": "BDD",   "volume_cm": 4, "volume_td": 2, "volume_tp": 4},
    {"id": "m3",  "nom": "Réseaux informatiques",   "code": "RES",   "volume_cm": 4, "volume_td": 2, "volume_tp": 2},
    {"id": "m4",  "nom": "Mathématiques",           "code": "MATH",  "volume_cm": 4, "volume_td": 4, "volume_tp": 0},
    {"id": "m5",  "nom": "Programmation Objet",     "code": "POO",   "volume_cm": 2, "volume_td": 2, "volume_tp": 4},
    {"id": "m6",  "nom": "Systèmes d'exploitation", "code": "SE",    "volume_cm": 4, "volume_td": 2, "volume_tp": 2},
    {"id": "m7",  "nom": "Architecture",            "code": "ARCHI", "volume_cm": 4, "volume_td": 2, "volume_tp": 0},
    {"id": "m8",  "nom": "Génie logiciel",          "code": "GL",    "volume_cm": 4, "volume_td": 2, "volume_tp": 2},
    {"id": "m9",  "nom": "Intelligence artif.",     "code": "IA",    "volume_cm": 4, "volume_td": 2, "volume_tp": 2},
    {"id": "m10", "nom": "Développement web",       "code": "WEB",   "volume_cm": 2, "volume_td": 2, "volume_tp": 4}
]

# Génération aléatoire d'attributions pour chaque groupe
attributions = []
attr_id = 1
for g in groupes:
    # Chaque groupe a 4 matières
    m_sampled = random.sample(matieres, 4)
    for m in m_sampled:
        # Assigner un professeur aléatoire
        prof = random.choice(enseignants)
        attributions.append({
            "id": f"a{attr_id}",
            "matiere_id": m["id"],
            "groupe_id": g["id"],
            "enseignant_id": prof["id"],
            "semestre": 1
        })
        attr_id += 1

data = {
    "semestre": 1,
    "annee": 2026,
    "groupes": groupes,
    "enseignants": enseignants,
    "salles": salles,
    "matieres": matieres,
    "attributions": attributions
}

with open("/home/shanny/dev/CDC_ADOMC_EmploiDuTemps_ENI/autoplan-solver/data/eni_fictive.json", "w") as f:
    json.dump(data, f, indent=2, ensure_ascii=False)

print("JSON généré et mis à jour !")
