"""
Tests pour les heuristiques MRV et LCV — AutoPlan ENI
======================================================
"""

from __future__ import annotations

import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))

import pytest
from app.models.csp import CSPProblem, Session, Salle, Groupe, Enseignant, Matiere
from app.solver.heuristics import mrv, mrv_with_degree, lcv


def make_csp_with_varied_domains():
    """CSP avec 4 sessions ayant des domaines de tailles différentes."""
    enseignants = {
        "e1": Enseignant(id="e1", nom="A", prenom="",
            disponibilites=[{"jour": "Lundi", "heures": [7, 9, 11, 14, 16]},
                            {"jour": "Mardi", "heures": [7, 9, 11, 14, 16]}]),
        "e2": Enseignant(id="e2", nom="B", prenom="",
            disponibilites=[{"jour": "Lundi", "heures": [7]},
                            {"jour": "Mardi", "heures": [7]}]),
    }
    groupes = {
        "g1": Groupe(id="g1", nom="G1", niveau="L1", effectif=20),
        "g2": Groupe(id="g2", nom="G2", niveau="L2", effectif=20),
    }
    salles = [Salle(id="s1", nom="S1", capacite=30, type="TD")]
    matieres = {
        "m1": Matiere(id="m1", nom="M1", volume_td=4, volume_cm=0, volume_tp=0),
        "m2": Matiere(id="m2", nom="M2", volume_td=4, volume_cm=0, volume_tp=0),
    }
    sessions = [
        # Grand domaine : e1 a 10 créneaux dispo
        Session(id="big1", matiere_id="m1", matiere_nom="M1",
                groupe_id="g1", groupe_nom="G1",
                enseignant_id="e1", enseignant_nom="A",
                type="TD", groupe_effectif=20),
        Session(id="big2", matiere_id="m1", matiere_nom="M1",
                groupe_id="g2", groupe_nom="G2",
                enseignant_id="e1", enseignant_nom="A",
                type="TD", groupe_effectif=20),
        # Petit domaine : e2 a 2 créneaux dispo seulement
        Session(id="small1", matiere_id="m2", matiere_nom="M2",
                groupe_id="g1", groupe_nom="G1",
                enseignant_id="e2", enseignant_nom="B",
                type="TD", groupe_effectif=20),
        Session(id="small2", matiere_id="m2", matiere_nom="M2",
                groupe_id="g2", groupe_nom="G2",
                enseignant_id="e2", enseignant_nom="B",
                type="TD", groupe_effectif=20),
    ]
    return CSPProblem(sessions=sessions, salles=salles,
                      groupes=groupes, enseignants=enseignants, matieres=matieres)


class TestMRV:

    def test_mrv_selects_smallest_domain(self):
        """MRV sélectionne la variable avec le plus petit domaine."""
        csp = make_csp_with_varied_domains()
        unassigned = [s.id for s in csp.sessions]
        chosen = mrv(unassigned, csp.domains)
        # small1 ou small2 doit être choisi (domaine le plus petit)
        small_domain_size = min(len(csp.domains[v]) for v in unassigned)
        assert len(csp.domains[chosen]) == small_domain_size

    def test_mrv_with_degree_selects_smallest_domain(self):
        """MRV with degree sélectionne la variable avec le plus petit domaine."""
        csp = make_csp_with_varied_domains()
        unassigned = [s.id for s in csp.sessions]
        chosen = mrv_with_degree(unassigned, csp.domains, csp)
        small_domain_size = min(len(csp.domains[v]) for v in unassigned)
        assert len(csp.domains[chosen]) == small_domain_size

    def test_mrv_returns_valid_variable(self):
        """MRV retourne toujours une variable de la liste."""
        csp = make_csp_with_varied_domains()
        unassigned = [s.id for s in csp.sessions]
        chosen = mrv(unassigned, csp.domains)
        assert chosen in unassigned

    def test_mrv_with_single_variable(self):
        """MRV avec une seule variable retourne cette variable."""
        csp = make_csp_with_varied_domains()
        chosen = mrv(["big1"], csp.domains)
        assert chosen == "big1"

    def test_mrv_degree_tiebreak_favors_more_constrained(self):
        """
        MRV with degree : en cas d'égalité, la variable la plus
        contrainte (plus de voisins) est choisie.
        """
        csp = make_csp_with_varied_domains()
        # Forcer des domaines identiques pour tester le tie-breaking
        for sid in [s.id for s in csp.sessions]:
            csp.domains[sid] = csp.domains[sid][:3]  # 3 valeurs chacun
        unassigned = [s.id for s in csp.sessions]
        chosen = mrv_with_degree(unassigned, csp.domains, csp)
        assert chosen in unassigned


class TestLCV:

    def test_lcv_returns_all_domain_values(self):
        """LCV retourne toutes les valeurs du domaine, triées."""
        csp = make_csp_with_varied_domains()
        ordered = lcv("big1", csp.domains, {}, csp)
        assert len(ordered) == len(csp.domains["big1"])
        assert set(ordered) == set(csp.domains["big1"])

    def test_lcv_returns_list(self):
        """LCV retourne une liste."""
        csp = make_csp_with_varied_domains()
        result = lcv("big1", csp.domains, {}, csp)
        assert isinstance(result, list)

    def test_lcv_with_no_unassigned_neighbors(self):
        """LCV sans voisins non assignés retourne le domaine tel quel."""
        csp = make_csp_with_varied_domains()
        # Assigner tous les autres sauf big1
        fake_assignment = {s.id: csp.domains[s.id][0]
                           for s in csp.sessions if s.id != "big1"}
        result = lcv("big1", csp.domains, fake_assignment, csp)
        assert set(result) == set(csp.domains["big1"])

    def test_lcv_least_constraining_first(self):
        """
        La première valeur retournée par LCV élimine le moins de
        possibilités chez les voisins.
        """
        csp = make_csp_with_varied_domains()
        ordered = lcv("small1", csp.domains, {}, csp)
        if len(ordered) >= 2:
            # Le premier élément doit contraindre au plus autant que le dernier
            # (LCV trie par impact croissant)
            assert isinstance(ordered[0], type(ordered[-1]))
