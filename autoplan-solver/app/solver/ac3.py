"""
AC-3 (Arc Consistency 3) — AutoPlan ENI
=========================================
Algorithme de propagation par cohérence d'arc.

Rôle : Réduire les domaines en supprimant les valeurs incohérentes
avant (et pendant) la recherche.

Complexité : O(e × d³) où e = nombre d'arcs, d = taille max des domaines.

Deux fonctions exposées :
- ac3()       : propagation initiale sur tous les arcs
- ac3_from()  : propagation locale après affectation d'une variable (pour MAC)
"""

from __future__ import annotations

from collections import deque
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from app.models.csp import CSPProblem


def ac3(csp: CSPProblem) -> bool:
    """
    Algorithme AC-3 : propagation initiale des contraintes.

    Réduit les domaines de toutes les variables en supprimant les valeurs
    qui n'ont aucun support dans les domaines des voisins.

    Args:
        csp: Le problème CSP. Les domaines sont modifiés en place.

    Returns:
        True si tous les domaines restent non vides (CSP potentiellement faisable).
        False si un domaine devient vide (CSP infaisable).
    """
    # File d'attente de tous les arcs (Xi, Xj)
    queue = deque(csp.all_arcs())

    while queue:
        xi_id, xj_id = queue.popleft()

        if _revise(csp, xi_id, xj_id):
            # Le domaine de Xi a été réduit
            if len(csp.domains[xi_id]) == 0:
                return False  # Domaine vide → CSP infaisable

            # Réenquêter les arcs (Xk, Xi) pour tous les voisins Xk ≠ Xj
            for xk_id in csp.neighbors(xi_id):
                if xk_id != xj_id:
                    queue.append((xk_id, xi_id))

    return True


def ac3_from(csp: CSPProblem, var_id: str) -> bool:
    """
    AC-3 local : propagation à partir d'une variable qui vient d'être affectée.

    Utilisé dans MAC (Maintaining Arc Consistency) pour propager les
    conséquences d'une affectation pendant le backtracking.

    Args:
        csp: Le problème CSP.
        var_id: L'ID de la variable qui vient d'être affectée.

    Returns:
        True si tous les domaines restent non vides.
        False si un domaine devient vide.
    """
    # Enquêter uniquement les arcs (Xk, var_id) pour tous les voisins Xk
    queue = deque()
    for xk_id in csp.neighbors(var_id):
        queue.append((xk_id, var_id))

    while queue:
        xi_id, xj_id = queue.popleft()

        if _revise(csp, xi_id, xj_id):
            if len(csp.domains[xi_id]) == 0:
                return False

            for xk_id in csp.neighbors(xi_id):
                if xk_id != xj_id:
                    queue.append((xk_id, xi_id))

    return True


def _revise(csp: CSPProblem, xi_id: str, xj_id: str) -> bool:
    """
    Revise l'arc (Xi, Xj) : pour chaque valeur dans D(Xi), vérifie
    qu'il existe au moins une valeur dans D(Xj) compatible.

    Supprime de D(Xi) toute valeur sans support dans D(Xj).

    Args:
        csp: Le problème CSP.
        xi_id: ID de la variable Xi.
        xj_id: ID de la variable Xj.

    Returns:
        True si le domaine de Xi a été réduit.
    """
    revised = False
    domain_xi = csp.domains[xi_id]
    domain_xj = csp.domains[xj_id]

    # Itérer sur une copie car on modifie domain_xi
    values_to_remove = []

    for val_i in domain_xi:
        # Existe-t-il une valeur dans D(Xj) compatible avec val_i ?
        has_support = False
        for val_j in domain_xj:
            if csp.is_consistent(xi_id, val_i, xj_id, val_j):
                has_support = True
                break  # Un seul support suffit

        if not has_support:
            values_to_remove.append(val_i)
            revised = True

    # Supprimer les valeurs sans support
    if values_to_remove:
        csp.domains[xi_id] = [v for v in domain_xi if v not in values_to_remove]

    return revised
