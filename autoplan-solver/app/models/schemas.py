"""
Pydantic Schemas — AutoPlan ENI
================================
Schémas de validation pour l'API FastAPI du moteur CSP.
"""

from __future__ import annotations

from pydantic import BaseModel, Field
from typing import Optional


# ──────────────────────────────────────────────────────────────────────────────
# Input Schemas
# ──────────────────────────────────────────────────────────────────────────────

class GroupeInput(BaseModel):
    """Données d'un groupe pour la résolution."""
    id: str
    nom: str
    niveau: str
    filiere: str = ""
    effectif: int = 30
    semestre: int = 1


class EnseignantInput(BaseModel):
    """Données d'un enseignant pour la résolution."""
    id: str
    nom: str
    prenom: str = ""
    departement: str = ""
    heures_max: int = 18
    disponibilites: list[dict] = Field(default_factory=list)
    # [{"jour": "Lundi", "heures": [7, 9, 11]}, ...]


class SalleInput(BaseModel):
    """Données d'une salle pour la résolution."""
    id: str
    nom: str
    capacite: int
    type: str  # CM, TD, TP
    equipements: list[str] = Field(default_factory=list)
    disponible: bool = True


class MatiereInput(BaseModel):
    """Données d'une matière pour la résolution."""
    id: str
    nom: str
    code: str = ""
    volume_cm: int = 0
    volume_td: int = 0
    volume_tp: int = 0


class AttributionInput(BaseModel):
    """Association matière → groupe → enseignant."""
    id: str
    matiere_id: str
    groupe_id: str
    enseignant_id: str
    semestre: int = 1


class SolverParameters(BaseModel):
    """Paramètres configurables du solveur CSP."""
    timeout_seconds: int = Field(default=60, ge=10, le=300)
    enable_soft_constraints: bool = True
    prefer_morning_cm: bool = True
    max_consecutive_hours: int = Field(default=4, ge=2, le=6)
    avoid_friday_afternoon: bool = True
    max_min_conflicts_steps: int = Field(default=10000, ge=1000, le=100000)


class SolveRequest(BaseModel):
    """
    Requête de résolution du CSP.
    Contient toutes les données nécessaires pour construire et résoudre le problème.
    """
    semestre: int = 1
    annee: int = 2025
    groupes: list[GroupeInput]
    enseignants: list[EnseignantInput]
    salles: list[SalleInput]
    matieres: list[MatiereInput]
    attributions: list[AttributionInput]
    parametres: SolverParameters = Field(default_factory=SolverParameters)


# ──────────────────────────────────────────────────────────────────────────────
# Output Schemas
# ──────────────────────────────────────────────────────────────────────────────

class AffectationOutput(BaseModel):
    """Résultat d'une affectation : session → créneau."""
    session_id: str
    matiere: str
    type: str
    groupe: str
    enseignant: str
    jour: str
    heure: int
    salle: str
    duree_heures: int = 2


class ConflitOutput(BaseModel):
    """Description d'un conflit résiduel."""
    type: str  # H1, H2, H3, etc.
    description: str
    sessions_concernees: list[str]


class MetriquesOutput(BaseModel):
    """Métriques de performance de la résolution."""
    temps_ms: int
    nb_backtracks: int
    nb_variables: int
    nb_sessions_planifiees: int
    algorithme: str
    taille_domaine_initiale_avg: float = 0.0
    taille_domaine_apres_ac3_avg: float = 0.0


class SolveResponse(BaseModel):
    """
    Réponse de la résolution CSP.
    """
    statut: str  # SOLUTION_FOUND, PARTIAL_SOLUTION, NO_SOLUTION, TIMEOUT
    score_qualite: int = Field(default=0, ge=0, le=100)
    metriques: MetriquesOutput
    affectations: list[AffectationOutput] = Field(default_factory=list)
    conflits: list[ConflitOutput] = Field(default_factory=list)


class HealthResponse(BaseModel):
    """Réponse du health check."""
    status: str = "ok"
    service: str = "autoplan-solver"
    version: str = "1.0.0"
