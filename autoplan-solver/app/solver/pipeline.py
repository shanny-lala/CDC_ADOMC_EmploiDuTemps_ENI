"""
Pipeline d'orchestration CSP — AutoPlan ENI
=============================================
Orchestre l'ensemble de la résolution du problème CSP
en 5 étapes séquentielles :

1. Initialisation des domaines (filtrage initial)
2. AC-3 : propagation initiale des contraintes
3. MAC-Backtracking (MRV + LCV + AC-3 local)
4. Min-Conflicts (fallback si timeout)
5. Évaluation de la qualité et construction du résultat

Cette fonction est le point d'entrée principal pour la résolution.
"""

from __future__ import annotations

import time
import logging
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    pass

from app.models.csp import (
    CSPProblem,
    TimeSlot,
    Session,
    Salle,
    Groupe,
    Enseignant,
    Matiere,
    JOURS,
    HEURES,
    TYPES_COURS,
)
from app.models.schemas import (
    SolveRequest,
    SolveResponse,
    SolverParameters,
    AffectationOutput,
    ConflitOutput,
    MetriquesOutput,
)
from app.solver.ac3 import ac3
from app.solver.backtrack import backtrack
from app.solver.min_conflicts import min_conflicts, count_total_conflicts
from app.utils.constraints import check_hard_constraints
from app.utils.scoring import compute_quality_score

logger = logging.getLogger(__name__)


def solve_csp(request: SolveRequest) -> SolveResponse:
    """
    Point d'entrée principal de la résolution CSP.

    Transforme les données d'entrée en problème CSP, applique la
    pipeline algorithmique, et retourne le résultat formaté.

    Args:
        request: Requête contenant toutes les données et paramètres.

    Returns:
        SolveResponse avec statut, affectations, métriques et conflits.
    """
    start_time = time.time()
    params = request.parametres

    logger.info("═══ Démarrage de la résolution CSP ═══")
    logger.info(f"Paramètres: timeout={params.timeout_seconds}s, "
                f"soft_constraints={params.enable_soft_constraints}")

    # ─── Étape 0 : Construire le problème CSP ───
    csp, sessions = _build_csp(request)
    nb_variables = len(csp.sessions)

    if nb_variables == 0:
        return _empty_response(start_time)

    # Calculer les tailles de domaine initiales
    initial_domain_sizes = [len(d) for d in csp.domains.values()]
    avg_initial = sum(initial_domain_sizes) / len(initial_domain_sizes) if initial_domain_sizes else 0

    logger.info(f"CSP construit : {nb_variables} sessions, "
                f"domaine moyen initial = {avg_initial:.1f}")

    # Vérifier les domaines vides dès l'initialisation
    empty_domains = [sid for sid, d in csp.domains.items() if len(d) == 0]
    if empty_domains:
        logger.warning(f"{len(empty_domains)} sessions ont un domaine vide dès l'initialisation !")
        return _no_solution_response(
            start_time, nb_variables, avg_initial,
            reason="Domaines vides à l'initialisation — données incohérentes"
        )

    # ─── Étape 1 : AC-3 — Propagation initiale ───
    logger.info("Étape 1 : AC-3 — Propagation initiale...")
    ac3_result = ac3(csp)

    ac3_domain_sizes = [len(d) for d in csp.domains.values()]
    avg_after_ac3 = sum(ac3_domain_sizes) / len(ac3_domain_sizes) if ac3_domain_sizes else 0

    logger.info(f"AC-3 terminé : résultat={'OK' if ac3_result else 'INFAISABLE'}, "
                f"domaine moyen après AC-3 = {avg_after_ac3:.1f}")

    if not ac3_result:
        return _no_solution_response(
            start_time, nb_variables, avg_initial,
            avg_after_ac3=avg_after_ac3,
            reason="AC-3 a détecté l'infaisabilité du problème"
        )

    # ─── Étape 2-4 : MAC-Backtracking (MRV + LCV) ───
    logger.info("Étapes 2-4 : MAC-Backtracking (MRV + Degree + LCV)...")
    bt_result, bt_stats = backtrack(csp, timeout_seconds=params.timeout_seconds)

    algorithme = "AC3 + MRV_DEGREE + LCV + MAC_BACKTRACKING"

    if bt_result is not None and not bt_stats.timed_out:
        # Solution trouvée par backtracking
        logger.info(f"Solution trouvée par MAC-BT ! "
                     f"Backtracks={bt_stats.nb_backtracks}, "
                     f"Temps={bt_stats.elapsed_ms}ms")
        return _build_response(
            csp=csp,
            assignment=bt_result,
            statut="SOLUTION_FOUND",
            algorithme=algorithme,
            nb_backtracks=bt_stats.nb_backtracks,
            start_time=start_time,
            nb_variables=nb_variables,
            avg_initial=avg_initial,
            avg_after_ac3=avg_after_ac3,
            params=params,
        )

    # ─── Étape 5 : Min-Conflicts (fallback) ───
    if bt_stats.timed_out:
        logger.info(f"MAC-BT timeout après {bt_stats.elapsed_ms}ms. "
                     f"Passage à Min-Conflicts...")

        # Réinitialiser les domaines pour Min-Conflicts
        # (le backtracking peut les avoir modifiés)
        csp_mc = _build_csp(request)[0]
        ac3(csp_mc)

        mc_result, mc_stats = min_conflicts(
            csp_mc,
            max_steps=params.max_min_conflicts_steps,
            initial_assignment=bt_result,  # Partir de la meilleure affectation partielle
        )

        algorithme = "AC3 + MRV_DEGREE + LCV + MAC_BT(timeout) + MIN_CONFLICTS"

        if mc_result is not None and mc_stats.converged:
            logger.info(f"Min-Conflicts a convergé en {mc_stats.nb_steps} étapes !")
            return _build_response(
                csp=csp_mc,
                assignment=mc_result,
                statut="SOLUTION_FOUND",
                algorithme=algorithme,
                nb_backtracks=bt_stats.nb_backtracks,
                start_time=start_time,
                nb_variables=nb_variables,
                avg_initial=avg_initial,
                avg_after_ac3=avg_after_ac3,
                params=params,
            )
        elif mc_result is not None:
            # Solution partielle (avec conflits résiduels)
            conflicts_count = count_total_conflicts(csp_mc, mc_result)
            logger.warning(f"Min-Conflicts n'a pas convergé. "
                          f"Conflits résiduels : {conflicts_count}")
            return _build_response(
                csp=csp_mc,
                assignment=mc_result,
                statut="PARTIAL_SOLUTION",
                algorithme=algorithme,
                nb_backtracks=bt_stats.nb_backtracks,
                start_time=start_time,
                nb_variables=nb_variables,
                avg_initial=avg_initial,
                avg_after_ac3=avg_after_ac3,
                params=params,
            )

    # Aucune solution trouvée
    logger.error("Aucune solution trouvée.")
    return _no_solution_response(
        start_time, nb_variables, avg_initial,
        avg_after_ac3=avg_after_ac3,
        reason="Backtracking et Min-Conflicts n'ont pas trouvé de solution"
    )


# ──────────────────────────────────────────────────────────────────────────────
# Construction du CSP à partir de la requête
# ──────────────────────────────────────────────────────────────────────────────

def _build_csp(request: SolveRequest) -> tuple[CSPProblem, list[Session]]:
    """
    Construit le CSPProblem à partir des données de la requête.

    Génère les sessions à partir des attributions et des volumes horaires.
    """
    # Construire les dictionnaires
    groupes = {g.id: Groupe(
        id=g.id, nom=g.nom, niveau=g.niveau,
        filiere=g.filiere, effectif=g.effectif, semestre=g.semestre
    ) for g in request.groupes}

    enseignants = {e.id: Enseignant(
        id=e.id, nom=e.nom, prenom=e.prenom,
        departement=e.departement, heures_max=e.heures_max,
        disponibilites=e.disponibilites
    ) for e in request.enseignants}

    salles = [Salle(
        id=s.id, nom=s.nom, capacite=s.capacite,
        type=s.type, equipements=s.equipements, disponible=s.disponible
    ) for s in request.salles]

    matieres = {m.id: Matiere(
        id=m.id, nom=m.nom, code=m.code,
        volume_cm=m.volume_cm, volume_td=m.volume_td, volume_tp=m.volume_tp
    ) for m in request.matieres}

    # Générer les sessions à partir des attributions
    sessions: list[Session] = []
    session_counter = 0

    for attr in request.attributions:
        matiere = matieres.get(attr.matiere_id)
        groupe = groupes.get(attr.groupe_id)
        enseignant = enseignants.get(attr.enseignant_id)

        if not matiere or not groupe or not enseignant:
            logger.warning(f"Attribution {attr.id} : référence invalide, ignorée.")
            continue

        # Générer les sessions CM
        nb_cm = matiere.volume_cm // 2  # Chaque session = 2h
        for i in range(nb_cm):
            session_counter += 1
            sessions.append(Session(
                id=f"sess_{session_counter}",
                matiere_id=matiere.id,
                matiere_nom=matiere.nom,
                groupe_id=groupe.id,
                groupe_nom=groupe.nom,
                enseignant_id=enseignant.id,
                enseignant_nom=f"{enseignant.nom} {enseignant.prenom}",
                type="CM",
                duree_heures=2,
                groupe_effectif=groupe.effectif,
            ))

        # Générer les sessions TD
        nb_td = matiere.volume_td // 2
        for i in range(nb_td):
            session_counter += 1
            sessions.append(Session(
                id=f"sess_{session_counter}",
                matiere_id=matiere.id,
                matiere_nom=matiere.nom,
                groupe_id=groupe.id,
                groupe_nom=groupe.nom,
                enseignant_id=enseignant.id,
                enseignant_nom=f"{enseignant.nom} {enseignant.prenom}",
                type="TD",
                duree_heures=2,
                groupe_effectif=groupe.effectif,
            ))

        # Générer les sessions TP
        nb_tp = matiere.volume_tp // 2
        for i in range(nb_tp):
            session_counter += 1
            sessions.append(Session(
                id=f"sess_{session_counter}",
                matiere_id=matiere.id,
                matiere_nom=matiere.nom,
                groupe_id=groupe.id,
                groupe_nom=groupe.nom,
                enseignant_id=enseignant.id,
                enseignant_nom=f"{enseignant.nom} {enseignant.prenom}",
                type="TP",
                duree_heures=2,
                groupe_effectif=groupe.effectif,
            ))

    logger.info(f"Sessions générées : {len(sessions)} "
                f"(CM={sum(1 for s in sessions if s.type == 'CM')}, "
                f"TD={sum(1 for s in sessions if s.type == 'TD')}, "
                f"TP={sum(1 for s in sessions if s.type == 'TP')})")

    csp = CSPProblem(
        sessions=sessions,
        salles=salles,
        groupes=groupes,
        enseignants=enseignants,
        matieres=matieres,
    )

    return csp, sessions


# ──────────────────────────────────────────────────────────────────────────────
# Construction des réponses
# ──────────────────────────────────────────────────────────────────────────────

def _build_response(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
    statut: str,
    algorithme: str,
    nb_backtracks: int,
    start_time: float,
    nb_variables: int,
    avg_initial: float,
    avg_after_ac3: float,
    params: SolverParameters,
) -> SolveResponse:
    """Construit la SolveResponse à partir du résultat de la résolution."""
    elapsed_ms = int((time.time() - start_time) * 1000)

    # Construire les affectations
    salle_map = {s.id: s for s in csp.salles}
    affectations = []
    for sid, slot in assignment.items():
        session = csp.session_map[sid]
        salle = salle_map.get(slot.salle_id)
        affectations.append(AffectationOutput(
            session_id=sid,
            matiere=session.matiere_nom,
            type=session.type,
            groupe=session.groupe_nom,
            enseignant=session.enseignant_nom,
            jour=slot.jour,
            heure=slot.heure,
            salle=salle.nom if salle else slot.salle_id,
            duree_heures=session.duree_heures,
        ))

    # Vérifier les conflits résiduels
    violations = check_hard_constraints(csp, assignment)
    conflits = [
        ConflitOutput(
            type=v["type"],
            description=v["description"],
            sessions_concernees=v["sessions"],
        )
        for v in violations
    ]

    # Score de qualité
    params_dict = {
        "max_consecutive_hours": params.max_consecutive_hours,
    } if params.enable_soft_constraints else {}

    score = compute_quality_score(csp, assignment, params_dict)

    # Ajuster le statut si des conflits existent
    if conflits and statut == "SOLUTION_FOUND":
        statut = "PARTIAL_SOLUTION"

    return SolveResponse(
        statut=statut,
        score_qualite=score,
        metriques=MetriquesOutput(
            temps_ms=elapsed_ms,
            nb_backtracks=nb_backtracks,
            nb_variables=nb_variables,
            nb_sessions_planifiees=len(assignment),
            algorithme=algorithme,
            taille_domaine_initiale_avg=avg_initial,
            taille_domaine_apres_ac3_avg=avg_after_ac3,
        ),
        affectations=affectations,
        conflits=conflits,
    )


def _empty_response(start_time: float) -> SolveResponse:
    """Réponse pour un CSP sans variables."""
    return SolveResponse(
        statut="NO_SOLUTION",
        score_qualite=0,
        metriques=MetriquesOutput(
            temps_ms=int((time.time() - start_time) * 1000),
            nb_backtracks=0,
            nb_variables=0,
            nb_sessions_planifiees=0,
            algorithme="N/A",
        ),
        affectations=[],
        conflits=[
            ConflitOutput(
                type="ERROR",
                description="Aucune session à planifier. Vérifiez les attributions.",
                sessions_concernees=[],
            )
        ],
    )


def _no_solution_response(
    start_time: float,
    nb_variables: int,
    avg_initial: float,
    avg_after_ac3: float = 0.0,
    reason: str = "",
) -> SolveResponse:
    """Réponse quand aucune solution n'est trouvée."""
    return SolveResponse(
        statut="NO_SOLUTION",
        score_qualite=0,
        metriques=MetriquesOutput(
            temps_ms=int((time.time() - start_time) * 1000),
            nb_backtracks=0,
            nb_variables=nb_variables,
            nb_sessions_planifiees=0,
            algorithme="AC3",
            taille_domaine_initiale_avg=avg_initial,
            taille_domaine_apres_ac3_avg=avg_after_ac3,
        ),
        affectations=[],
        conflits=[
            ConflitOutput(
                type="NO_SOLUTION",
                description=reason or "Aucune solution trouvée",
                sessions_concernees=[],
            )
        ],
    )
