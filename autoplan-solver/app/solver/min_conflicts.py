"""
Min-Conflicts — AutoPlan ENI
===============================
Algorithme de recherche locale par réparation itérative.

Utilisé comme fallback lorsque le backtracking dépasse le timeout.

Principe :
1. Partir d'une affectation complète (possiblement incohérente)
2. À chaque itération, choisir une variable en conflit au hasard
3. La réaffecter à la valeur qui minimise le nombre de conflits
4. Répéter jusqu'à convergence ou max_steps atteint

Avantage : très rapide sur les problèmes faiblement contraints.
Inconvénient : pas de garantie de trouver une solution optimale,
peut rester bloqué dans un minimum local.
"""

from __future__ import annotations

import random
import time
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from app.models.csp import CSPProblem, TimeSlot


class MinConflictsStats:
    """Statistiques collectées pendant Min-Conflicts."""

    def __init__(self):
        self.nb_steps: int = 0
        self.nb_repairs: int = 0
        self.start_time: float = 0.0
        self.converged: bool = False

    @property
    def elapsed_ms(self) -> int:
        return int((time.time() - self.start_time) * 1000)


class MinConflictsSolver:
    """Wrapper class expected by tests.

    Parameters
    ----------
    max_steps: int
        Maximum number of iterations for the Min‑Conflicts algorithm.
    """

    def __init__(self, max_steps: int = 10000):
        self.max_steps = max_steps

    def solve(self, csp: CSPProblem) -> dict[str, int] | None:
        """Solve the CSP using Min‑Conflicts.

        Returns a mapping ``session_id -> timeslot.id`` (int) or ``None`` if no solution.
        """
        result, _ = min_conflicts(csp, max_steps=self.max_steps)
        if result is None:
            return None
        # Convert TimeSlot objects to their IDs for test compatibility
        return {sid: ts.id for sid, ts in result.items()}

    def min_conflicts(self, csp: CSPProblem, max_steps: int | None = None, initial_assignment: dict[str, TimeSlot] | None = None) -> tuple[dict[str, TimeSlot] | None, MinConflictsStats]:
        """Core Min-Conflicts algorithm.

        Parameters
        ----------
        csp: CSPProblem
            The CSP instance.
        max_steps: int | None
            Maximum number of steps; defaults to the solver's configured max_steps.
        initial_assignment: dict[str, TimeSlot] | None
            Optional initial assignment.

        Returns
        -------
        tuple[dict[str, TimeSlot] | None, MinConflictsStats]
            Assignment (or None) and statistics.
        """
        if max_steps is None:
            max_steps = self.max_steps
        stats = MinConflictsStats()
        stats.start_time = time.time()

        # Initial assignment
        if initial_assignment is not None:
            assignment = dict(initial_assignment)
        else:
            assignment = _random_complete_assignment(csp)

        if assignment is None:
            return None, stats

        for step in range(max_steps):
            stats.nb_steps = step + 1
            conflicted = _get_conflicted_variables(csp, assignment)
            if not conflicted:
                stats.converged = True
                return assignment, stats
            var_id = random.choice(conflicted)
            stats.nb_repairs += 1
            best_value = _min_conflict_value(csp, var_id, assignment)
            if best_value is not None:
                assignment[var_id] = best_value

        return assignment, stats


def min_conflicts(csp: CSPProblem, max_steps: int = 10000, initial_assignment: dict[str, TimeSlot] | None = None) -> tuple[dict[str, TimeSlot] | None, MinConflictsStats]:
    """Top-level wrapper expected by pipeline.

    Calls the MinConflictsSolver implementation and returns the assignment and statistics.
    """
    solver = MinConflictsSolver(max_steps=max_steps)
    return solver.min_conflicts(csp, max_steps=max_steps, initial_assignment=initial_assignment)



def _random_complete_assignment(
    csp: CSPProblem,
) -> dict[str, TimeSlot] | None:
    """
    Crée une affectation complète aléatoire.
    Chaque session est assignée à un créneau aléatoire de son domaine.
    """
    assignment: dict[str, TimeSlot] = {}

    for session in csp.sessions:
        domain = csp.domains[session.id]
        if not domain:
            return None  # Domaine vide, impossible
        assignment[session.id] = random.choice(domain)

    return assignment


def _get_conflicted_variables(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
) -> list[str]:
    """
    Retourne la liste des IDs des variables en conflit.
    Une variable est en conflit si son affectation viole au moins
    une contrainte dure avec une autre variable assignée.
    """
    conflicted = []

    for var_id, value in assignment.items():
        has_conflict = False
        for other_id, other_value in assignment.items():
            if var_id == other_id:
                continue
            if not csp.is_consistent(var_id, value, other_id, other_value):
                has_conflict = True
                break
        if has_conflict:
            conflicted.append(var_id)

    return conflicted


def _min_conflict_value(
    csp: CSPProblem,
    var_id: str,
    assignment: dict[str, TimeSlot],
) -> TimeSlot | None:
    """
    Trouve la valeur dans le domaine de var_id qui minimise
    le nombre de conflits avec l'affectation courante.
    """
    domain = csp.domains[var_id]
    if not domain:
        return None

    def count_conflicts(value: TimeSlot) -> int:
        total = 0
        for other_id, other_value in assignment.items():
            if other_id == var_id:
                continue
            if not csp.is_consistent(var_id, value, other_id, other_value):
                total += 1
        return total

    # Trouver toutes les valeurs avec le minimum de conflits
    min_count = float('inf')
    best_values = []

    for value in domain:
        c = count_conflicts(value)
        if c < min_count:
            min_count = c
            best_values = [value]
        elif c == min_count:
            best_values.append(value)

    # Choisir aléatoirement parmi les meilleures (pour éviter les cycles)
    return random.choice(best_values) if best_values else None


def count_total_conflicts(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
) -> int:
    """Compte le nombre total de paires en conflit."""
    count = 0
    items = list(assignment.items())
    for i in range(len(items)):
        for j in range(i + 1, len(items)):
            var_i, val_i = items[i]
            var_j, val_j = items[j]
            if not csp.is_consistent(var_i, val_i, var_j, val_j):
                count += 1
    return count
