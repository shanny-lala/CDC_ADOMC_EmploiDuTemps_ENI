# AutoPlan ENI 📅✨

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev/)
[![NodeJS](https://img.shields.io/badge/node.js-6DA55F?style=for-the-badge&logo=node.js&logoColor=white)](https://nodejs.org/)
[![Python](https://img.shields.io/badge/python-3670A0?style=for-the-badge&logo=python&logoColor=ffdd54)](https://www.python.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-005571?style=for-the-badge&logo=fastapi)](https://fastapi.tiangolo.com/)

**AutoPlan ENI** est une solution complète de génération et de gestion automatique d'emplois du temps conçue spécifiquement pour l'École Nationale d'Informatique (ENI). Le système repose sur un puissant moteur de contraintes (CSP) couplé à une API moderne et une application multiplateforme.

![Miniature du Projet](assets/miniature.png)

---

## 🎯 Fonctionnalités Principales

- **Génération Automatique** : Algorithme CSP avancé avec propagation AC-3, heuristiques MRV + Degré, et Min-Conflicts pour trouver des horaires optimaux.
- **Gestion Complète** : Interface intuitive pour gérer les enseignants, les groupes, les matières et les salles.
- **Tableau de Bord** : Vue d'ensemble des statistiques et de l'état du système.
- **Visualisation Interactive** : Affichage clair et détaillé des plannings générés.

---

## 📸 Aperçu de l'Application

| Authentification | Tableau de Bord |
|:---:|:---:|
| ![Connexion](assets/login.png) | ![Dashboard](assets/dashboard.png) |

| Gestion des Salles | Gestion des Enseignants |
|:---:|:---:|
| ![Salles](assets/salles.png) | ![Enseignants](assets/enseignants.png) |

| Configuration Matières | Gestion des Groupes |
|:---:|:---:|
| ![Matières](assets/matieres.png) | ![Groupes](assets/groupes.png) |

### Processus de Génération
| Configuration | En cours de génération | Résultat (Planning) |
|:---:|:---:|:---:|
| ![Config](assets/generation_auto.png) | ![Génération](assets/generation_50_percent.png) | ![Planning](assets/planning.png) |

---

## 🏗️ Architecture du Projet

Le projet est divisé en trois composants majeurs :

### 1. `autoplan_app` (Frontend - Flutter)
L'application cliente offrant l'interface utilisateur pour les administrateurs et les utilisateurs.
- **Technologies** : Flutter, Dart
- **Lancement** : `flutter run -d chrome` (ou sur émulateur/appareil physique)

### 2. `autoplan-api` (Backend Principal - Node.js)
L'API REST qui sert d'intermédiaire entre l'application, la base de données et le solveur. Elle gère l'authentification, le CRUD des entités (Salles, Enseignants, etc.) et le stockage des plannings.
- **Technologies** : Node.js, Express, Prisma (ORM), PostgreSQL/MySQL
- **Lancement** : `npm install` puis `npm run dev`

### 3. `autoplan-solver` (Moteur de Contraintes - Python)
Le cœur de l'application. Un microservice FastAPI qui reçoit les données, applique l'algorithme CSP et renvoie un emploi du temps valide.
- **Technologies** : Python, FastAPI, Algorithmes CSP
- **Lancement** : `uvicorn app.main:app --reload` (voir le README dédié dans le dossier pour plus de détails)

---

## 🚀 Démarrage Rapide

Pour exécuter le projet complet en local, vous devez lancer les 3 services simultanément.

### Prérequis
- Node.js (v18+)
- Python 3.10+
- Flutter SDK

### 1. Démarrer le Serveur Solveur (Python)
```bash
cd autoplan-solver
python -m venv venv
source venv/bin/activate  # ou venv\Scripts\activate sur Windows
pip install -r requirements.txt
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

### 2. Démarrer l'API Principale (Node.js)
```bash
cd autoplan-api
npm install
# Assurez-vous de configurer votre fichier .env (base de données, JWT, URL du solveur)
npm run dev
```

### 3. Démarrer l'Application Cliente (Flutter)
```bash
cd autoplan_app
flutter pub get
flutter run
```

---

## 👨‍💻 Auteur
**Shanny** - [@shanny-lala](https://github.com/shanny-lala)
Étudiant(e) passionné(e) par le développement logiciel et l'intelligence artificielle.
