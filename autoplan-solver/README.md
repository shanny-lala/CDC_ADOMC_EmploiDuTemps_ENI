# AutoPlan ENI – CSP Solver (Phase 1)

## Overview
**AutoPlan ENI** is a Python‑based Constraint Satisfaction Problem (CSP) engine that generates university timetables for the **École Nationale d'Informatique (ENI) Fianarantsoa**.  It implements the full algorithmic pipeline required by the project specification:
- AC‑3 (arc consistency) and MAC propagation
- MRV + Degree variable selection
- LCV value ordering
- MAC‑Backtracking search
- Min‑Conflicts fallback
- Quality scoring of hard and soft constraints

The solver is exposed via a **FastAPI** HTTP API (`POST /solve`) and ships a comprehensive unit‑test suite and benchmark script.

## Repository Layout
```
autoplan-solver/
├── app/
│   ├── __init__.py
│   ├── main.py            # FastAPI entry point
│   ├── models/
│   │   ├── __init__.py
│   │   ├── csp.py          # Core data structures
│   │   └── schemas.py      # Pydantic request/response models
│   ├── solver/
│   │   ├── __init__.py
│   │   ├── ac3.py
│   │   ├── heuristics.py
│   │   ├── backtrack.py
│   │   ├── min_conflicts.py
│   │   └── pipeline.py
│   └── utils/
│       ├── __init__.py
│       ├── constraints.py
│       └── scoring.py
├── data/
│   └── eni_fictive.json   # Sample dataset (generated for tests)
├── tests/
│   ├── test_ac3.py
│   ├── test_heuristics.py
│   ├── test_backtrack.py
│   ├── test_min_conflicts.py
│   ├── test_pipeline.py
│   └── test_benchmark.py
├── requirements.txt
└── README.md               # (this file)
```

## Installation
```bash
# Clone the repository
git clone https://github.com/yourorg/autoplan-solver.git
cd autoplan-solver

# Create a virtual environment (recommended)
python3 -m venv venv
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt
```

## Running the API
```bash
# Start the FastAPI server (development mode)
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```
The service will be reachable at `http://localhost:8000`.

### Example request
```bash
curl -X POST http://localhost:8000/solve \
     -H "Content-Type: application/json" \
     -d @data/eni_fictive.json
```
The response contains the schedule, a quality score, and any constraint violations.

## Testing
All unit tests are written with **pytest**.
```bash
pytest -q
```
A successful run should report **0 failures**.

## Benchmark
The benchmark suite measures solving time for three dataset sizes (small, medium, large).  Run:
```bash
python -m tests.test_benchmark
```
The script prints average runtime; the target is **< 30 s** for the medium‑size dataset (~50 sessions).

## Data
- The folder `data/eni_fictive.json` contains a synthetic dataset that matches the schema defined in `app/models/schemas.py`.  It is used for the test suite and benchmark.
- Real ENI data (institution description, staff list, programmes, etc.) is documented in the project’s master specification (`CDC_ADOMC_EmploiDuTemps_ENI.md`).  When actual operational data becomes available, simply replace the JSON file with a file that follows the same structure.

## Extending / Contributing
1. Add new constraints or scoring rules in `app/utils/constraints.py` and `app/utils/scoring.py`.
2. Extend the test suite under `tests/` to cover new features.
3. Follow PEP 8 style and run `flake8` before committing.

---
*Generated on 2026‑05‑22 by Antigravity – your AI coding assistant.*
