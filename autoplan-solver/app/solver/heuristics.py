"""
Heuristiques de sélection — AutoPlan ENI
==========================================
Implémentation des heuristiques MRV et LCV pour le backtracking.

MRV (Minimum Remaining Values) :
  Sélectionne la variable non assignée ayant le plus petit domaine restant.
  Stratégie "fail-first" : détecte les échecs inévitables le plus tôt possible.
  Tie-breaking par degré de contrainte (Degree Heuristic).

LCV (Least Constraining Value) :
  Ordonne les valeurs du domaine par impact croissant sur les voisins.
  Stratégie "fail-last" : choisit d'abord la valeur qui élimine le moins
  de valeurs dans les domaines voisins.
"""

from __future__ import annotations

from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from app.models.csp import CSPProblem, TimeSlot


def mrv(
    unassigned: list[str],
    domains: dict[str, list[TimeSlot]],
) -> str:
    """
    MRV (Minimum Remaining Values) simple.

    Sélectionne la variable non assignée ayant le plus petit domaine restant.

    Args:
        unassigned: Liste des IDs de variables non assignées.
        domains: Domaines actuels de chaque variable.

    Returns:
        ID de la variable sélectionnée.
    """
    return min(unassigned, key=lambda v: len(domains[v]))


def mrv_with_degree(
    unassigned: list[str],
    domains: dict[str, list[TimeSlot]],
    csp: CSPProblem,
) -> str:
    """
    MRV avec tie-breaking par degré de contrainte (Degree Heuristic).

    En cas d'égalité de taille de domaine, sélectionne la variable
    avec le plus grand nombre de contraintes (voisins non assignés).

    Args:
        unassigned: Liste des IDs de variables non assignées.
        domains: Domaines actuels.
        csp: Le problème CSP (pour accéder au graphe de contraintes).

    Returns:
        ID de la variable sélectionnée.
    """
    unassigned_set = set(unassigned)

    def sort_key(var_id: str) -> tuple[int, int]:
        domain_size = len(domains[var_id])
        # Degré = nombre de voisins non encore assignés
        unassigned_neighbors = sum(
            1 for n in csp.neighbors(var_id) if n in unassigned_set
        )
        # On minimise domain_size, puis on maximise le degré (d'où le négatif)
        return (domain_size, -unassigned_neighbors)

    return min(unassigned, key=sort_key)


def lcv(
    var_id: str,
    domains: dict[str, list[TimeSlot]],
    assignment: dict[str, TimeSlot],
    csp: CSPProblem,
) -> list[TimeSlot]:
    """
    LCV (Least Constraining Value).

    Trie les valeurs du domaine de la variable choisie par ordre
    croissant d'impact sur les domaines des voisins non assignés.

    La valeur qui élimine le moins de possibilités chez les voisins
    est choisie en premier, maximisant les chances de trouver une solution.

    Args:
        var_id: ID de la variable dont on ordonne le domaine.
        domains: Domaines actuels.
        assignment: Affectation courante.
        csp: Le problème CSP.

    Returns:
        Liste ordonnée des valeurs du domaine (moins contraignante en premier).
    """
    # Identifier les voisins non encore assignés
    unassigned_neighbors = [
        n for n in csp.neighbors(var_id)
        if n not in assignment
    ]

    # Si pas de voisins non assignés, l'ordre n'a pas d'importance
    if not unassigned_neighbors:
        return list(domains[var_id])

    def count_eliminated(val: TimeSlot) -> int:
        """Compte le nombre de valeurs éliminées chez les voisins."""
        total = 0
        for neighbor_id in unassigned_neighbors:
            for n_val in domains[neighbor_id]:
                if not csp.is_consistent(var_id, val, neighbor_id, n_val):
                    total += 1
        return total

    return sorted(domains[var_id], key=count_eliminated)

# Compatibility wrappers for test imports

def mrv_degree_heuristic(
    unassigned: list[str],
    domains: dict[str, list[TimeSlot]],
    csp: CSPProblem,
) -> str:
    """Alias for :func:`mrv_with_degree` used in tests.

    The implementation simply forwards to ``mrv_with_degree``.
    """
    return mrv_with_degree(unassigned, domains, csp)


def lcv_ordering(
    var_id: str,
    domains: dict[str, list[TimeSlot]],
    assignment: dict[str, TimeSlot],
    csp: CSPProblem,
) -> list[TimeSlot]:
    """Alias for :func:`lcv` used in tests.

    Returns the ordered list of values for the variable.
    """
    return lcv(var_id, domains, assignment, csp)
