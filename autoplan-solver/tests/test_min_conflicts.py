import pytest
from app.solver.min_conflicts import MinConflictsSolver
from app.models.csp import CSPProblem, Session, TimeSlot

def create_sample_csp():
    # Simple CSP with two sessions and two timeslots, no hard constraints
    ts1 = TimeSlot(id=1, day='Monday', start='08:00', end='10:00')
    ts2 = TimeSlot(id=2, day='Monday', start='10:00', end='12:00')
    session1 = Session(id=1, groupe='G1', enseignant='E1', salle='S1')
    session2 = Session(id=2, groupe='G2', enseignant='E2', salle='S2')
    problem = CSPProblem(
        sessions=[session1, session2],
        timeslots=[ts1, ts2]
    )
    return problem

def test_min_conflicts_solves_simple_csp():
    problem = create_sample_csp()
    solver = MinConflictsSolver(max_steps=100)
    result = solver.solve(problem)
    assert result is not None
    assert len(result) == 2
    # Ensure assignments are within domain
    for session_id, timeslot in result.items():
        assert timeslot in [1, 2]
