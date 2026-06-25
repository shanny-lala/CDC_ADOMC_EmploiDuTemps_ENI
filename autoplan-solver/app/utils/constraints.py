"""
Contraintes CSP — AutoPlan ENI
===============================
Implémentation des contraintes dures (H1–H6) et souples (S1–S6)
pour le problème de planification d'emplois du temps.

Contraintes dures (ne peuvent jamais être violées) :
  H1 : Un enseignant ne peut pas enseigner deux cours simultanément
  H2 : Un groupe ne peut pas suivre deux cours simultanément
  H3 : Une salle ne peut accueillir deux cours simultanément
  H4 : La salle doit pouvoir accueillir le groupe (capacité)
  H5 : Le créneau doit être dans les disponibilités de l'enseignant
  H6 : Toute session doit être planifiée exactement une fois

Contraintes souples (pénalisées dans le score de qualité) :
  S1 : Trous dans la journée d'un groupe (-5 pts)
  S2 : Plus de 4 heures consécutives pour un groupe (-8 pts)
  S3 : TD non précédé de son CM dans la semaine (-3 pts)
  S4 : Déséquilibre de charge horaire entre jours pour un enseignant (-4 pts)
  S5 : CM planifié en après-midi tardif 16h-18h (-2 pts)
  S6 : Cours le vendredi après 14h (-2 pts)
"""

from __future__ import annotations

from collections import defaultdict
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from app.models.csp import CSPProblem, TimeSlot, Session


# ──────────────────────────────────────────────────────────────────────────────
# Vérification de cohérence entre deux affectations (pour AC-3)
# ──────────────────────────────────────────────────────────────────────────────

def is_consistent_pair(
    csp: CSPProblem,
    xi_id: str,
    val_i: TimeSlot,
    xj_id: str,
    val_j: TimeSlot,
) -> bool:
    """
    Vérifie si deux affectations (Xi=val_i, Xj=val_j) sont mutuellement
    cohérentes vis-à-vis des contraintes dures H1, H2, H3.

    Cette fonction est le cœur de la vérification de cohérence utilisée
    par AC-3 et le backtracking.
    """
    return csp.is_consistent(xi_id, val_i, xj_id, val_j)


# ──────────────────────────────────────────────────────────────────────────────
# Vérification complète de toutes les contraintes dures
# ──────────────────────────────────────────────────────────────────────────────

def check_hard_constraints(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
) -> list[dict]:
    """
    Vérifie toutes les contraintes dures sur une affectation complète ou partielle.

    Returns:
        Liste des violations détectées, chacune décrite par :
        {"type": "H1"|"H2"|"H3"|"H4"|"H5", "description": str,
         "sessions": [id1, id2]}
    """
    violations = []

    assigned_sessions = [
        (sid, slot) for sid, slot in assignment.items()
    ]
    n = len(assigned_sessions)

    for i in range(n):
        sid_i, slot_i = assigned_sessions[i]
        si = csp.session_map[sid_i]

        # H4 : capacité salle
        salle_i = _find_salle(csp, slot_i.salle_id)
        if salle_i and salle_i.capacite < si.groupe_effectif:
            violations.append({
                "type": "H4",
                "description": (
                    f"Salle {salle_i.nom} (cap={salle_i.capacite}) trop petite "
                    f"pour {si.groupe_nom} (eff={si.groupe_effectif})"
                ),
                "sessions": [sid_i],
            })

        # H5 : disponibilité enseignant
        ens = csp.enseignants.get(si.enseignant_id)
        if ens and not ens.est_disponible(slot_i.jour, slot_i.heure):
            violations.append({
                "type": "H5",
                "description": (
                    f"{ens.nom} {ens.prenom} n'est pas disponible "
                    f"le {slot_i.jour} à {slot_i.heure}h"
                ),
                "sessions": [sid_i],
            })

        for j in range(i + 1, n):
            sid_j, slot_j = assigned_sessions[j]
            sj = csp.session_map[sid_j]

            same_time = (slot_i.jour == slot_j.jour and slot_i.heure == slot_j.heure)
            if not same_time:
                continue

            # H1 : même enseignant
            if si.enseignant_id == sj.enseignant_id:
                violations.append({
                    "type": "H1",
                    "description": (
                        f"{si.enseignant_nom} affecté à deux cours simultanément "
                        f"le {slot_i.jour} à {slot_i.heure}h : "
                        f"{si.matiere_nom} ({si.groupe_nom}) et "
                        f"{sj.matiere_nom} ({sj.groupe_nom})"
                    ),
                    "sessions": [sid_i, sid_j],
                })

            # H2 : même groupe
            if si.groupe_id == sj.groupe_id:
                violations.append({
                    "type": "H2",
                    "description": (
                        f"Groupe {si.groupe_nom} a deux cours simultanés "
                        f"le {slot_i.jour} à {slot_i.heure}h : "
                        f"{si.matiere_nom} et {sj.matiere_nom}"
                    ),
                    "sessions": [sid_i, sid_j],
                })

            # H3 : même salle
            if slot_i.salle_id == slot_j.salle_id:
                salle = _find_salle(csp, slot_i.salle_id)
                salle_nom = salle.nom if salle else slot_i.salle_id
                violations.append({
                    "type": "H3",
                    "description": (
                        f"Salle {salle_nom} utilisée deux fois "
                        f"le {slot_i.jour} à {slot_i.heure}h : "
                        f"{si.matiere_nom} et {sj.matiere_nom}"
                    ),
                    "sessions": [sid_i, sid_j],
                })

    return violations


def count_hard_violations(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
) -> int:
    """Compte le nombre total de violations de contraintes dures."""
    return len(check_hard_constraints(csp, assignment))


# ──────────────────────────────────────────────────────────────────────────────
# Contraintes souples — Calcul des pénalités
# ──────────────────────────────────────────────────────────────────────────────

def compute_soft_penalties(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
    params: dict | None = None,
) -> dict[str, float]:
    """
    Calcule les pénalités des contraintes souples S1–S6.

    Returns:
        Dictionnaire {"S1": pénalité, "S2": pénalité, ..., "total": somme}
    """
    if params is None:
        params = {}

    max_consecutive = params.get("max_consecutive_hours", 4)

    penalties = {
        "S1": _penalty_s1_gaps(csp, assignment),
        "S2": _penalty_s2_consecutive(csp, assignment, max_consecutive),
        "S3": _penalty_s3_td_before_cm(csp, assignment),
        "S4": _penalty_s4_teacher_balance(csp, assignment),
        "S5": _penalty_s5_cm_late_afternoon(csp, assignment),
        "S6": _penalty_s6_friday_afternoon(csp, assignment),
    }
    penalties["total"] = sum(penalties.values())
    return penalties


def _penalty_s1_gaps(csp: CSPProblem, assignment: dict[str, TimeSlot]) -> float:
    """
    S1 : Trous dans la journée d'un groupe (-5 pts par trou).
    Un trou est un créneau libre entre deux créneaux occupés.
    """
    penalty = 0.0
    group_schedule = _build_group_schedule(csp, assignment)

    for groupe_id, jours in group_schedule.items():
        for jour, heures in jours.items():
            if len(heures) < 2:
                continue
            sorted_h = sorted(heures)
            for i in range(len(sorted_h) - 1):
                # Créneaux possibles entre deux cours
                gap = _count_slots_between(sorted_h[i], sorted_h[i + 1])
                penalty += gap * 5.0

    return penalty


def _penalty_s2_consecutive(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
    max_consecutive: int,
) -> float:
    """
    S2 : Plus de max_consecutive heures consécutives pour un groupe (-8 pts).
    """
    penalty = 0.0
    group_schedule = _build_group_schedule(csp, assignment)

    for groupe_id, jours in group_schedule.items():
        for jour, heures in jours.items():
            consecutive = _max_consecutive_hours(sorted(heures))
            if consecutive > max_consecutive:
                penalty += (consecutive - max_consecutive) * 8.0

    return penalty


def _penalty_s3_td_before_cm(csp: CSPProblem, assignment: dict[str, TimeSlot]) -> float:
    """
    S3 : TD non précédé de son CM dans la même semaine (-3 pts).
    Vérifie que le CM d'une matière est planifié avant le TD pour le même groupe.
    """
    penalty = 0.0

    # Grouper les sessions par (matiere_id, groupe_id)
    sessions_by_matiere_groupe: dict[tuple, dict[str, list]] = defaultdict(
        lambda: defaultdict(list)
    )
    for sid, slot in assignment.items():
        session = csp.session_map[sid]
        key = (session.matiere_id, session.groupe_id)
        sessions_by_matiere_groupe[key][session.type].append(
            (slot.jour, slot.heure)
        )

    from app.models.csp import JOURS

    for (mat_id, grp_id), types in sessions_by_matiere_groupe.items():
        if "CM" in types and "TD" in types:
            # Le CM le plus tôt
            cm_slots = types["CM"]
            td_slots = types["TD"]
            earliest_cm = min(cm_slots, key=lambda x: (JOURS.index(x[0]), x[1]))
            for td_slot in td_slots:
                td_order = (JOURS.index(td_slot[0]), td_slot[1])
                cm_order = (JOURS.index(earliest_cm[0]), earliest_cm[1])
                if td_order <= cm_order:
                    penalty += 3.0

    return penalty


def _penalty_s4_teacher_balance(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
) -> float:
    """
    S4 : Déséquilibre de charge entre les jours pour un enseignant (-4 pts).
    Pénalise si l'écart entre le jour le plus chargé et le moins chargé est > 2.
    """
    penalty = 0.0
    teacher_schedule: dict[str, dict[str, int]] = defaultdict(lambda: defaultdict(int))

    for sid, slot in assignment.items():
        session = csp.session_map[sid]
        teacher_schedule[session.enseignant_id][slot.jour] += session.duree_heures

    for ens_id, jours in teacher_schedule.items():
        if len(jours) < 2:
            continue
        hours = list(jours.values())
        diff = max(hours) - min(hours)
        if diff > 2:
            penalty += (diff - 2) * 4.0

    return penalty


def _penalty_s5_cm_late_afternoon(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
) -> float:
    """
    S5 : CM planifié en après-midi tardif (16h–18h) (-2 pts).
    """
    penalty = 0.0
    for sid, slot in assignment.items():
        session = csp.session_map[sid]
        if session.type == "CM" and slot.heure >= 16:
            penalty += 2.0
    return penalty


def _penalty_s6_friday_afternoon(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
) -> float:
    """
    S6 : Cours le vendredi après 14h (-2 pts).
    """
    penalty = 0.0
    for sid, slot in assignment.items():
        if slot.jour == "Vendredi" and slot.heure >= 14:
            penalty += 2.0
    return penalty


# ──────────────────────────────────────────────────────────────────────────────
# Utilitaires internes
# ──────────────────────────────────────────────────────────────────────────────

def _find_salle(csp: CSPProblem, salle_id: str):
    """Trouve une salle par son ID."""
    for s in csp.salles:
        if s.id == salle_id:
            return s
    return None


def _build_group_schedule(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
) -> dict[str, dict[str, list[int]]]:
    """
    Construit l'emploi du temps par groupe :
    {groupe_id: {jour: [heures]}}
    """
    schedule: dict[str, dict[str, list[int]]] = defaultdict(lambda: defaultdict(list))
    for sid, slot in assignment.items():
        session = csp.session_map[sid]
        schedule[session.groupe_id][slot.jour].append(slot.heure)
    return schedule


def _count_slots_between(h1: int, h2: int) -> int:
    """
    Compte le nombre de créneaux libres entre deux heures de début.
    Les créneaux sont : 7, 9, 11, 14, 16.
    On considère un gap uniquement entre créneaux du même demi-jour
    ou adjacents logiquement.
    """
    from app.models.csp import HEURES

    idx1 = HEURES.index(h1) if h1 in HEURES else -1
    idx2 = HEURES.index(h2) if h2 in HEURES else -1
    if idx1 < 0 or idx2 < 0:
        return 0
    gaps = idx2 - idx1 - 1
    return max(0, gaps)


def _max_consecutive_hours(sorted_heures: list[int]) -> int:
    """
    Calcule le nombre maximum d'heures consécutives à partir d'une
    liste triée d'heures de début.
    """
    if not sorted_heures:
        return 0

    from app.models.csp import HEURES

    max_consec = 2  # Chaque créneau = 2h
    current_consec = 2

    for i in range(1, len(sorted_heures)):
        h_prev = sorted_heures[i - 1]
        h_curr = sorted_heures[i]

        idx_prev = HEURES.index(h_prev) if h_prev in HEURES else -1
        idx_curr = HEURES.index(h_curr) if h_curr in HEURES else -1

        if idx_curr == idx_prev + 1:
            current_consec += 2
        else:
            current_consec = 2

        max_consec = max(max_consec, current_consec)

    return max_consec
