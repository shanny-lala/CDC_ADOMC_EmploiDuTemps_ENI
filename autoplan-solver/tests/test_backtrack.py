import pytest
from app.models.csp import TimeSlot, Session, CSPProblem
from app.solver.backtrack import backtrack_search
from app.solver.heuristics import mrv_degree_heuristic, lcv_ordering

@pytest.fixture
def simple_csp():
    # Define simple CSP with two variables and binary constraint
    ts1 = TimeSlot(id=1, day='Monday', period=1)
    ts2 = TimeSlot(id=2, day='Monday', period=2)
    sess_a = Session(id='A', teacher='T1', groupe='G1', salle='S1', duration=1)
    sess_b = Session(id='B', teacher='T2', groupe='G2', salle='S2', duration=1)
    problem = CSPProblem(variables=[sess_a, sess_b], domains={sess_a.id: [ts1, ts2], sess_b.id: [ts1, ts2]})
    # Add constraint that sessions cannot share same timeslot
    def not_same_time(a, b):
        return a != b
    problem.add_binary_constraint(sess_a.id, sess_b.id, not_same_time)
    return problem

def test_backtrack_success(simple_csp):
    assignment = backtrack_search(simple_csp, mrv_degree_heuristic, lcv_ordering)
    assert assignment is not None
    # Verify that assignment satisfies constraint
    ts_a = assignment['A']
    ts_b = assignment['B']
    assert ts_a != ts_b

def test_backtrack_failure():
    # CSP with impossible constraint (both variables must have same timeslot but only one slot available)
    ts = TimeSlot(id=1, day='Monday', period=1)
    sess_a = Session(id='A', teacher='T1', groupe='G1', salle='S1', duration=1)
    sess_b = Session(id='B', teacher='T2', groupe='G2', salle='S2', duration=1)
    problem = CSPProblem(variables=[sess_a, sess_b], domains={sess_a.id: [ts], sess_b.id: [ts]})
    def same_time(a, b):
        return a == b
    problem.add_binary_constraint(sess_a.id, sess_b.id, same_time)
    assignment = backtrack_search(problem, mrv_degree_heuristic, lcv_ordering)
    assert assignment is None
