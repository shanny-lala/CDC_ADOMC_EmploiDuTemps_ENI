"""Generate AutoPlan ENI presentation PPTX."""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))

from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.enum.text import PP_ALIGN
from gen_pptx_helpers import *

prs = Presentation()
prs.slide_width = Inches(13.333)
prs.slide_height = Inches(7.5)
W = prs.slide_width
H = prs.slide_height

# ═══════════════════════ SLIDE 1: Title ═══════════════════════
s = prs.slides.add_slide(prs.slide_layouts[6])
set_slide_bg(s)
add_accent_line(s, Inches(1), Inches(1.8), Inches(1.2), ACCENT_PURPLE)
add_text_box(s, Inches(1), Inches(2.0), Inches(8), Inches(1), "AutoPlan ENI", 48, WHITE, True)
add_text_box(s, Inches(1), Inches(3.0), Inches(9), Inches(0.6),
    "Système de Génération Automatique d'Emploi du Temps", 24, ACCENT_BLUE, False)
add_text_box(s, Inches(1), Inches(3.7), Inches(9), Inches(0.5),
    "École Nationale d'Informatique — Fianarantsoa", 16, GRAY)
add_text_box(s, Inches(1), Inches(4.5), Inches(6), Inches(0.4),
    "Projet ADOMC  •  Année universitaire 2025–2026", 14, GRAY)
# Decorative shape
add_shape_rect(s, Inches(9.5), Inches(1.5), Inches(3), Inches(3), CARD_BG)
add_text_box(s, Inches(9.7), Inches(2.0), Inches(2.6), Inches(0.5), "🧠 CSP", 28, ACCENT_BLUE, True, PP_ALIGN.CENTER)
add_text_box(s, Inches(9.7), Inches(2.6), Inches(2.6), Inches(0.4), "AC-3 + MAC", 16, ACCENT_GREEN, False, PP_ALIGN.CENTER)
add_text_box(s, Inches(9.7), Inches(3.1), Inches(2.6), Inches(0.4), "MRV + LCV", 16, ACCENT_PURPLE, False, PP_ALIGN.CENTER)
add_text_box(s, Inches(9.7), Inches(3.6), Inches(2.6), Inches(0.4), "Min-Conflicts", 16, ACCENT_ORANGE, False, PP_ALIGN.CENTER)
add_text_box(s, Inches(1), Inches(6.5), Inches(6), Inches(0.4),
    "Présenté par RAHAJARASONY Lala Shanny", 13, GRAY)
add_notes(s, """Bonjour à tous. Je suis RAHAJARASONY Lala Shanny et je vais vous présenter AutoPlan ENI, notre système de génération automatique d'emploi du temps pour l'ENI Fianarantsoa, développé dans le cadre du projet ADOMC.""")

# ═══════════════════════ SLIDE 2: Équipe ═══════════════════════
s = prs.slides.add_slide(prs.slide_layouts[6])
set_slide_bg(s)
add_accent_line(s, Inches(0.8), Inches(0.6), Inches(1), ACCENT_BLUE)
add_text_box(s, Inches(0.8), Inches(0.75), Inches(6), Inches(0.6), "L'Équipe du Projet", 32, WHITE, True)

members = [
    ("1540H-F", "RAHAJARASONY Lala Shanny", ACCENT_BLUE),
    ("1465H-F", "MATOANIAINA Ida Walter", ACCENT_GREEN),
    ("1485H-F", "MANJAKARAY Joachim", ACCENT_PURPLE),
    ("1457H-F", "RAJOELISON Lalaharitiana Marie Lucienne", ACCENT_ORANGE),
]
for i, (num, name, clr) in enumerate(members):
    add_member_card(s, Inches(1.2), Inches(2.0 + i * 0.8), num, name, clr)

add_text_box(s, Inches(7), Inches(2.0), Inches(5), Inches(0.5), "Encadrement", 18, ACCENT_BLUE, True)
add_text_box(s, Inches(7), Inches(2.5), Inches(5), Inches(0.4), "Département Informatique — ENI Fianarantsoa", 14, GRAY)
add_text_box(s, Inches(7), Inches(3.5), Inches(5), Inches(0.5), "Module : ADOMC", 16, ACCENT_GREEN, True)
add_text_box(s, Inches(7), Inches(4.0), Inches(5), Inches(0.4), "Analyse, Décision, Optimisation,", 13, GRAY)
add_text_box(s, Inches(7), Inches(4.3), Inches(5), Inches(0.4), "Modélisation, Complexité", 13, GRAY)
add_notes(s, """Notre équipe est composée de 4 étudiants de l'ENI Fianarantsoa. Ce projet a été réalisé dans le cadre du module ADOMC.""")

# ═══════════════════════ SLIDE 3: Problématique ═══════════════════════
s = prs.slides.add_slide(prs.slide_layouts[6])
set_slide_bg(s)
add_accent_line(s, Inches(0.8), Inches(0.6), Inches(1), ACCENT_ORANGE)
add_text_box(s, Inches(0.8), Inches(0.75), Inches(8), Inches(0.6), "Problématique & Contexte", 32, WHITE, True)

add_card(s, Inches(0.8), Inches(1.8), Inches(5.5), Inches(2.2), "⚠ Le Problème", [
    "Planification manuelle = fastidieux et sujet aux erreurs",
    "Conflits horaires fréquents (profs, salles, groupes)",
    "Contraintes multiples à respecter simultanément",
    "Temps considérable pour les responsables pédagogiques",
], ACCENT_ORANGE)

add_card(s, Inches(7), Inches(1.8), Inches(5.5), Inches(2.2), "✅ Notre Solution", [
    "Modélisation en Problème de Satisfaction de Contraintes",
    "Résolution automatique par algorithmes IA",
    "Application mobile cross-platform (Flutter)",
    "Résultat en moins de 30 secondes",
], ACCENT_GREEN)

add_card(s, Inches(0.8), Inches(4.3), Inches(11.7), Inches(1.8), "🎯 Objectifs du Projet", [
    "Automatiser la génération d'emplois du temps pour l'ENI",
    "Respecter toutes les contraintes dures (pas de conflits) et optimiser les contraintes souples",
    "Fournir une interface intuitive pour la gestion et la visualisation des plannings",
], ACCENT_BLUE)

add_notes(s, """La planification manuelle des emplois du temps est un processus long et source d'erreurs. Notre solution modélise ce problème en CSP et le résout automatiquement grâce à des algorithmes d'IA, avec un résultat en moins de 30 secondes.""")

# ═══════════════════════ SLIDE 4: Architecture ═══════════════════════
s = prs.slides.add_slide(prs.slide_layouts[6])
set_slide_bg(s)
add_accent_line(s, Inches(0.8), Inches(0.6), Inches(1), ACCENT_PURPLE)
add_text_box(s, Inches(0.8), Inches(0.75), Inches(8), Inches(0.6), "Architecture 3-Tiers", 32, WHITE, True)

# Tier 1
add_card(s, Inches(0.5), Inches(1.8), Inches(3.8), Inches(3.5), "📱 Frontend — Flutter", [
    "Application mobile cross-platform",
    "UI Glassmorphism premium",
    "Riverpod (state management)",
    "GoRouter (navigation)",
    "Dio (HTTP client)",
    "Écrans: Auth, Dashboard, CRUD, Solver, Planning",
], ACCENT_BLUE)

# Tier 2
add_card(s, Inches(4.7), Inches(1.8), Inches(3.8), Inches(3.5), "🔧 Backend — Node.js", [
    "Express + TypeScript",
    "Prisma ORM + PostgreSQL",
    "JWT Auth + RBAC (3 rôles)",
    "Swagger/OpenAPI docs",
    "Bull + Redis (jobs async)",
    "API RESTful complète",
], ACCENT_GREEN)

# Tier 3
add_card(s, Inches(8.9), Inches(1.8), Inches(3.8), Inches(3.5), "🧠 Solveur CSP — Python", [
    "FastAPI (POST /solve)",
    "AC-3 (cohérence d'arc)",
    "MAC-Backtracking",
    "MRV + Degree (sélection)",
    "LCV (ordonnancement valeurs)",
    "Min-Conflicts (fallback)",
], ACCENT_PURPLE)

# Arrows
add_text_box(s, Inches(4.1), Inches(3.2), Inches(0.7), Inches(0.4), "⟷", 24, ACCENT_BLUE, True, PP_ALIGN.CENTER)
add_text_box(s, Inches(8.4), Inches(3.2), Inches(0.7), Inches(0.4), "⟷", 24, ACCENT_GREEN, True, PP_ALIGN.CENTER)

# DB row
add_card(s, Inches(3), Inches(5.6), Inches(3.5), Inches(1.3), "🗄 PostgreSQL", [
    "8 tables: groupes, enseignants, salles,",
    "matieres, attributions, plannings, affectations, utilisateurs",
], ACCENT_ORANGE)

add_card(s, Inches(7), Inches(5.6), Inches(3.5), Inches(1.3), "⚡ Redis", [
    "File d'attente Bull",
    "Traitement asynchrone des jobs solver",
], RGBColor(0xEF, 0x44, 0x44))

add_notes(s, """L'architecture est en 3 tiers: le frontend Flutter communique avec le backend Node.js qui orchestre les appels au solveur Python. PostgreSQL stocke toutes les données, Redis gère la file d'attente des jobs de résolution.""")

# ═══════════════════════ SLIDE 5: Algorithmes CSP ═══════════════════════
s = prs.slides.add_slide(prs.slide_layouts[6])
set_slide_bg(s)
add_accent_line(s, Inches(0.8), Inches(0.6), Inches(1), ACCENT_GREEN)
add_text_box(s, Inches(0.8), Inches(0.75), Inches(10), Inches(0.6), "Pipeline Algorithmique CSP", 32, WHITE, True)

steps = [
    ("1", "AC-3", "Cohérence d'arc\nO(e×d³)", ACCENT_BLUE, Inches(0.3)),
    ("2", "MRV+Deg", "Sélection de\nvariable", ACCENT_GREEN, Inches(2.8)),
    ("3", "LCV", "Ordonnancement\ndes valeurs", ACCENT_PURPLE, Inches(5.3)),
    ("4", "MAC-BT", "Backtracking +\npropagation", ACCENT_ORANGE, Inches(7.8)),
    ("5", "Min-Conf", "Réparation\nlocale (fallback)", RGBColor(0xEF, 0x44, 0x44), Inches(10.3)),
]
for num, title, desc, clr, left in steps:
    add_shape_rect(s, left, Inches(1.8), Inches(2.2), Inches(1.6), CARD_BG)
    add_accent_line(s, left, Inches(1.8), Inches(0.5), clr)
    add_text_box(s, left + Inches(0.1), Inches(1.9), Inches(0.3), Inches(0.3), num, 14, clr, True)
    add_text_box(s, left + Inches(0.4), Inches(1.9), Inches(1.7), Inches(0.3), title, 16, WHITE, True)
    add_text_box(s, left + Inches(0.1), Inches(2.3), Inches(2), Inches(0.8), desc, 11, GRAY)

# Arrows between steps
for x in [Inches(2.5), Inches(5.0), Inches(7.5), Inches(10.0)]:
    add_text_box(s, x, Inches(2.3), Inches(0.4), Inches(0.4), "→", 20, ACCENT_BLUE, True, PP_ALIGN.CENTER)

# Constraints section
add_text_box(s, Inches(0.8), Inches(3.8), Inches(6), Inches(0.5), "Contraintes Modélisées", 22, WHITE, True)

add_card(s, Inches(0.5), Inches(4.4), Inches(5.8), Inches(2.5), "🔴 Contraintes Dures (Hard)", [
    "H1: Un enseignant ne peut pas être dans 2 salles au même créneau",
    "H2: Un groupe ne peut pas avoir 2 cours au même créneau",
    "H3: Une salle ne peut accueillir qu'un seul cours par créneau",
    "H4: La capacité de la salle ≥ effectif du groupe",
    "H5: Compatibilité type salle/cours (TP→Labo, CM→Amphi)",
], RGBColor(0xEF, 0x44, 0x44))

add_card(s, Inches(6.8), Inches(4.4), Inches(5.8), Inches(2.5), "🟡 Contraintes Souples (Soft)", [
    "S1: Répartition équilibrée des cours sur la semaine",
    "S2: Éviter les trous dans l'emploi du temps",
    "S3: Respecter les préférences horaires des enseignants",
    "S4: Limiter le nombre d'heures consécutives",
    "S5: Regrouper les TP en blocs",
], ACCENT_ORANGE)

add_notes(s, """Le pipeline CSP commence par AC-3 pour réduire les domaines, puis utilise MRV+Degree pour choisir la variable la plus contrainte, LCV pour ordonner les valeurs, MAC-Backtracking pour la recherche, et Min-Conflicts en fallback. Les contraintes dures garantissent la faisabilité, les souples optimisent la qualité.""")

# ═══════════════════════ SLIDE 6: Base de données ═══════════════════════
s = prs.slides.add_slide(prs.slide_layouts[6])
set_slide_bg(s)
add_accent_line(s, Inches(0.8), Inches(0.6), Inches(1), ACCENT_ORANGE)
add_text_box(s, Inches(0.8), Inches(0.75), Inches(8), Inches(0.6), "Modèle de Données", 32, WHITE, True)

tables = [
    ("Groupe", "id, nom, niveau, filière,\neffectif, semestre", ACCENT_BLUE, Inches(0.5), Inches(1.7)),
    ("Enseignant", "id, nom, prénom, dept,\nheures_max, disponibilités", ACCENT_GREEN, Inches(3.3), Inches(1.7)),
    ("Salle", "id, nom, capacité, type,\néquipements, disponible", ACCENT_PURPLE, Inches(6.1), Inches(1.7)),
    ("Matière", "id, nom, code,\nvol_CM, vol_TD, vol_TP", ACCENT_ORANGE, Inches(8.9), Inches(1.7)),
    ("Attribution", "matière → groupe →\nenseignant, semestre", RGBColor(0xEF, 0x44, 0x44), Inches(0.5), Inches(3.9)),
    ("Planning", "semestre, année, statut,\nscore, temps, algorithme", ACCENT_BLUE, Inches(3.3), Inches(3.9)),
    ("Affectation", "session, salle, matière,\njour, heure, durée", ACCENT_GREEN, Inches(6.1), Inches(3.9)),
    ("Utilisateur", "email, password (bcrypt),\nrôle (admin/enseignant/étudiant)", ACCENT_PURPLE, Inches(8.9), Inches(3.9)),
]
for name, desc, clr, l, t in tables:
    add_shape_rect(s, l, t, Inches(2.5), Inches(1.6), CARD_BG)
    add_accent_line(s, l, t, Inches(0.4), clr)
    add_text_box(s, l + Inches(0.1), t + Inches(0.1), Inches(2.3), Inches(0.3), name, 14, clr, True)
    add_text_box(s, l + Inches(0.1), t + Inches(0.5), Inches(2.3), Inches(1), desc, 10, GRAY)

add_text_box(s, Inches(0.8), Inches(6.0), Inches(10), Inches(0.5),
    "Prisma ORM  •  PostgreSQL  •  Migrations automatiques  •  Relations & contraintes d'unicité", 14, GRAY)

add_notes(s, """La base de données PostgreSQL contient 8 tables gérées par Prisma ORM. Les entités métier (Groupe, Enseignant, Salle, Matière) sont liées par les Attributions. Les résultats du solveur sont stockés dans Planning et Affectation. L'authentification utilise le modèle Utilisateur avec 3 rôles.""")

# ═══════════════════════ SLIDE 7: Démo vidéo ═══════════════════════
s = prs.slides.add_slide(prs.slide_layouts[6])
set_slide_bg(s)
add_accent_line(s, Inches(0.8), Inches(0.6), Inches(1), ACCENT_BLUE)
add_text_box(s, Inches(0.8), Inches(0.75), Inches(8), Inches(0.6), "Démonstration Vidéo", 32, WHITE, True)

add_shape_rect(s, Inches(2), Inches(2), Inches(9.3), Inches(4.5), CARD_BG)
add_text_box(s, Inches(2.5), Inches(3), Inches(8.3), Inches(1), "▶  Lancer la vidéo de démonstration", 28, ACCENT_BLUE, True, PP_ALIGN.CENTER)
add_text_box(s, Inches(2.5), Inches(4), Inches(8.3), Inches(0.5), "Durée : ~7 minutes", 18, GRAY, False, PP_ALIGN.CENTER)

items_demo = [
    "Authentification (JWT) → Dashboard",
    "Gestion CRUD (Groupes, Enseignants, Salles, Matières)",
    "Configuration & lancement du Solveur CSP",
    "Visualisation de l'emploi du temps généré",
]
add_bullet_list(s, Inches(3.5), Inches(4.6), Inches(6), Inches(2), items_demo, 14, WHITE)

add_notes(s, """C'est le moment de lancer la vidéo de démonstration de 7 minutes. La vidéo montre le flux complet: authentification, gestion des entités CRUD, lancement du solveur, et visualisation du planning généré.""")

# ═══════════════════════ SLIDE 8: Conclusion ═══════════════════════
s = prs.slides.add_slide(prs.slide_layouts[6])
set_slide_bg(s)
add_accent_line(s, Inches(0.8), Inches(0.6), Inches(1), ACCENT_GREEN)
add_text_box(s, Inches(0.8), Inches(0.75), Inches(8), Inches(0.6), "Conclusion & Perspectives", 32, WHITE, True)

add_card(s, Inches(0.5), Inches(1.8), Inches(5.8), Inches(2.2), "✅ Résultats Obtenus", [
    "Solveur CSP fonctionnel avec 6 algorithmes",
    "API REST complète avec authentification",
    "Application Flutter cross-platform opérationnelle",
    "Résolution < 30s pour ~50 sessions",
], ACCENT_GREEN)

add_card(s, Inches(6.8), Inches(1.8), Inches(5.8), Inches(2.2), "🚀 Perspectives", [
    "Déploiement en production à l'ENI",
    "Algorithmes génétiques pour optimisation",
    "Notifications push pour changements",
    "Export PDF des emplois du temps",
], ACCENT_PURPLE)

add_card(s, Inches(0.5), Inches(4.3), Inches(11.7), Inches(1.2), "🛠 Technologies Utilisées", [
    "Python 3 (FastAPI) • Node.js (Express/TypeScript) • Flutter/Dart • PostgreSQL • Redis • Prisma ORM • Bull • Swagger",
], ACCENT_BLUE)

add_text_box(s, Inches(2), Inches(6.0), Inches(9.3), Inches(0.8),
    "Merci de votre attention !", 28, ACCENT_BLUE, True, PP_ALIGN.CENTER)

add_notes(s, """En conclusion, nous avons réussi à développer un système complet de génération automatique d'emploi du temps. Le solveur CSP utilise 6 algorithmes complémentaires et résout le problème en moins de 30 secondes. Les perspectives incluent le déploiement en production et l'ajout d'algorithmes génétiques. Merci de votre attention, nous sommes ouverts à vos questions.""")

# ═══════════════════════ SAVE ═══════════════════════
out = os.path.join(os.path.dirname(__file__), "AutoPlan_ENI_Presentation.pptx")
prs.save(out)
print(f"✅ Presentation saved: {out}")
