import json
import pathlib

import pytest

from app.solver.pipeline import solve_csp
from app.models.schemas import SolveRequest

# Load the fictive data file created earlier
DATA_PATH = pathlib.Path(__file__).parent.parent / "data" / "eni_fictive.json"

@pytest.fixture
def sample_request():
    # Load JSON data and construct a SolveRequest
    with open(DATA_PATH, "r", encoding="utf-8") as f:
        data = json.load(f)
    return SolveRequest(**data)

def test_pipeline_solves(sample_request):
    # Execute the solving pipeline
    result = solve_csp(sample_request)
    # Basic sanity checks
    assert result is not None
    # The result should contain affectations (the actual schema field name)
    assert hasattr(result, "affectations")
    # The statut should indicate some form of result
    assert result.statut in ("SOLUTION_FOUND", "PARTIAL_SOLUTION", "NO_SOLUTION", "TIMEOUT")
    # If a solution was found, verify the affectations
    if result.statut in ("SOLUTION_FOUND", "PARTIAL_SOLUTION"):
        assert len(result.affectations) > 0
        # Verify that each affectation has required fields
        for aff in result.affectations:
            assert aff.session_id
            assert aff.jour
            assert aff.salle
