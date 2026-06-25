"""
FastAPI Application — AutoPlan ENI Solver
==========================================
Point d'entrée de l'API REST du moteur CSP.

Endpoints :
  POST /solve   — Résoudre le problème de planification
  GET  /health  — Health check
"""

from __future__ import annotations

import logging
from contextlib import asynccontextmanager

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware

from app.models.schemas import SolveRequest, SolveResponse, HealthResponse
from app.solver.pipeline import solve_csp

# Configuration du logging
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s │ %(levelname)-8s │ %(name)s │ %(message)s",
    datefmt="%H:%M:%S",
)
logger = logging.getLogger("autoplan-solver")


@asynccontextmanager
async def lifespan(app: FastAPI):
    """Lifecycle manager for FastAPI application."""
    logger.info("╔══════════════════════════════════════════════╗")
    logger.info("║   AutoPlan ENI — Moteur CSP v1.0             ║")
    logger.info("║   Prêt à résoudre les emplois du temps       ║")
    logger.info("╚══════════════════════════════════════════════╝")
    yield
    logger.info("AutoPlan ENI Solver arrêté.")


app = FastAPI(
    title="AutoPlan ENI — Moteur CSP",
    description=(
        "Moteur de résolution de contraintes (CSP) pour la planification "
        "automatique d'emplois du temps universitaires. "
        "Utilise AC-3, MRV, LCV, MAC-Backtracking et Min-Conflicts."
    ),
    version="1.0.0",
    lifespan=lifespan,
)

# CORS — permettre les appels depuis l'API Node.js et le frontend Flutter
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # En production, restreindre aux origines autorisées
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/health", response_model=HealthResponse, tags=["System"])
async def health_check():
    """
    Health check endpoint.
    Vérifie que le service est opérationnel.
    """
    return HealthResponse()


@app.post("/solve", response_model=SolveResponse, tags=["Solver"])
async def solve(request: SolveRequest):
    """
    Résoudre le problème de planification d'emploi du temps.

    Reçoit les données (groupes, enseignants, salles, matières, attributions)
    et les paramètres de résolution. Exécute la pipeline CSP complète :
    AC-3 → MRV + LCV → MAC-Backtracking → Min-Conflicts (fallback).

    Retourne le planning généré avec métriques de performance.
    """
    try:
        logger.info(f"Requête reçue : {len(request.groupes)} groupes, "
                    f"{len(request.enseignants)} enseignants, "
                    f"{len(request.salles)} salles, "
                    f"{len(request.matieres)} matières, "
                    f"{len(request.attributions)} attributions")

        result = solve_csp(request)

        logger.info(f"Résultat : statut={result.statut}, "
                    f"score={result.score_qualite}, "
                    f"temps={result.metriques.temps_ms}ms, "
                    f"sessions={result.metriques.nb_sessions_planifiees}/{result.metriques.nb_variables}")

        return result

    except Exception as e:
        logger.error(f"Erreur lors de la résolution : {e}", exc_info=True)
        raise HTTPException(
            status_code=500,
            detail=f"Erreur interne du solveur : {str(e)}"
        )


if __name__ == "__main__":
    import uvicorn
    uvicorn.run("app.main:app", host="0.0.0.0", port=8000, reload=True)
