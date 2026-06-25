"""
Scoring — AutoPlan ENI
========================
Calcul du score de qualité (0–100) basé sur la satisfaction
des contraintes souples S1–S6.

Score = 100 − Σ pénalités normalisées
"""

from __future__ import annotations

from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from app.models.csp import CSPProblem, TimeSlot

from app.utils.constraints import compute_soft_penalties, count_hard_violations


def compute_quality_score(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
    params: dict | None = None,
) -> int:
    """
    Calcule le score de qualité (0–100) d'une solution.

    Le score commence à 100 et est réduit par les pénalités des
    contraintes souples. Les contraintes dures violées réduisent
    fortement le score (−20 pts par violation).

    Args:
        csp: Le problème CSP.
        assignment: L'affectation session → créneau.
        params: Paramètres optionnels (max_consecutive_hours, etc.).

    Returns:
        Score entier entre 0 et 100.
    """
    score = 100.0

    # Pénalités pour violations de contraintes dures
    hard_violations = count_hard_violations(csp, assignment)
    score -= hard_violations * 20.0

    # Pénalités pour contraintes souples
    soft_penalties = compute_soft_penalties(csp, assignment, params)
    total_soft = soft_penalties["total"]

    # Normaliser : les pénalités souples sont plafonnées à 60 pts d'impact
    # pour laisser de la place aux contraintes dures dans le score
    nb_sessions = len(assignment)
    if nb_sessions > 0:
        # Normalisation par rapport au nombre de sessions
        max_expected_penalty = nb_sessions * 5.0  # estimation du max
        normalized = min(total_soft / max(max_expected_penalty, 1.0), 1.0) * 60.0
        score -= normalized

    return max(0, min(100, int(round(score))))


def get_score_breakdown(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
    params: dict | None = None,
) -> dict:
    """
    Retourne le détail du calcul du score.

    Returns:
        {
            "score": int,
            "hard_violations": int,
            "soft_penalties": {"S1": float, ..., "total": float},
            "details": str
        }
    """
    hard = count_hard_violations(csp, assignment)
    soft = compute_soft_penalties(csp, assignment, params)
    score = compute_quality_score(csp, assignment, params)

    return {
        "score": score,
        "hard_violations": hard,
        "soft_penalties": soft,
        "details": _format_details(hard, soft, score),
    }


def _format_details(hard: int, soft: dict, score: int) -> str:
    """Formate les détails du score en texte lisible."""
    lines = [f"Score de qualité : {score}/100"]
    lines.append(f"Violations dures : {hard}")
    lines.append(f"Pénalités souples :")
    for key in ["S1", "S2", "S3", "S4", "S5", "S6"]:
        if key in soft:
            lines.append(f"  {key} : {soft[key]:.1f}")
    lines.append(f"  Total : {soft.get('total', 0):.1f}")
    return "\n".join(lines)
