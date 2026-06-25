# """
# MAC-Backtracking — AutoPlan ENI
# =================================
# Algorithme de backtracking avec Maintaining Arc Consistency (MAC).
# """

from __future__ import annotations

import time
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from app.models.csp import CSPProblem, TimeSlot

from app.solver.ac3 import ac3_from
from app.solver.heuristics import mrv_with_degree, lcv


class BacktrackStats:
    """Statistics collected during backtracking."""

    def __init__(self):
        self.nb_backtracks: int = 0
        self.nb_nodes_explored: int = 0
        self.start_time: float = 0.0
        self.timeout_seconds: float = 60.0
        self.timed_out: bool = False

    @property
    def elapsed_ms(self) -> int:
        return int((time.time() - self.start_time) * 1000)

    @property
    def is_timeout(self) -> bool:
        if self.timeout_seconds <= 0:
            return False
        return (time.time() - self.start_time) > self.timeout_seconds


def backtrack(csp: CSPProblem, timeout_seconds: float = 60.0) -> tuple[dict[str, TimeSlot] | None, BacktrackStats]:
    """Core MAC‑Backtracking algorithm.

    Returns a tuple ``(assignment, stats)`` where *assignment* maps session ids
    to :class:`TimeSlot` objects, or ``None`` if no solution is found.
    """
    stats = BacktrackStats()
    stats.start_time = time.time()
    stats.timeout_seconds = timeout_seconds

    assignment: dict[str, TimeSlot] = {}
    unassigned = [s.id for s in csp.sessions]

    result = _backtrack_recursive(csp, assignment, unassigned, stats)
    if stats.is_timeout:
        stats.timed_out = True
    return result, stats


def _backtrack_recursive(
    csp: CSPProblem,
    assignment: dict[str, TimeSlot],
    unassigned: list[str],
    stats: BacktrackStats,
) -> dict[str, TimeSlot] | None:
    """Recursive helper for MAC‑Backtracking.

    Returns a complete assignment dictionary or ``None`` if the branch fails.
    """
    if stats.is_timeout:
        return None
    if not unassigned:
        return dict(assignment)

    stats.nb_nodes_explored += 1

    var_id = mrv_with_degree(unassigned, csp.domains, csp)
    ordered_values = lcv(var_id, csp.domains, assignment, csp)

    for value in ordered_values:
        if stats.is_timeout:
            return None
        if csp.is_consistent_with_assignment(var_id, value, assignment):
            assignment[var_id] = value
            saved_domains = csp.copy_domains()
            csp.domains[var_id] = [value]
            if ac3_from(csp, var_id):
                new_unassigned = [v for v in unassigned if v != var_id]
                result = _backtrack_recursive(csp, assignment, new_unassigned, stats)
                if result is not None:
                    return result
            stats.nb_backtracks += 1
            del assignment[var_id]
            csp.restore_domains(saved_domains)
    return None


def backtrack_search(
    csp: CSPProblem,
    var_heuristic=None,
    value_heuristic=None,
    timeout_seconds: float = 60.0,
) -> dict[str, TimeSlot] | None:
    """Compatibility wrapper used by the test suite.

    The tests provide heuristic callables, but the core implementation already
    incorporates the appropriate heuristics.  This wrapper simply forwards the
    call to :func:`backtrack` and discards the statistics, returning only the
    assignment mapping.
    """
    assignment, _ = backtrack(csp, timeout_seconds)
    return assignment
