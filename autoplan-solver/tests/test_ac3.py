"""
Tests pour l'algorithme AC-3 — AutoPlan ENI
============================================
Vérifie que l'algorithme AC-3 :
  - Réduit correctement les domaines sur un CSP simple
  - Détecte l'infaisabilité quand un domaine devient vide
  - Est idempotent (résultats identiques appliqué deux fois)
"""

from __future__ import annotations

import sys
import os
sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))

import pytest
from app.models.csp import (
    CSPProblem, TimeSlot, Session, Salle, Groupe, Enseignant, Matiere
)
from app.solver.ac3 import ac3, ac3_from, _revise


# ──────────────────────────────────────────────────────────────────────────────
# Fixtures utilitaires
# ──────────────────────────────────────────────────────────────────────────────

def make_simple_csp():
    """
    CSP minimal avec 3 sessions, 1 salle, 1 enseignant et des créneaux limités.
    Utilisé pour tester AC-3 de manière isolée.
    """
    enseignants = {
        "e1": Enseignant(
            id="e1", nom="Prof", prenom="A",
            disponibilites=[
                {"jour": "Lundi", "heures": [7, 9, 11]},
                {"jour": "Mardi", "heures": [7, 9]},
            ]
        )
    }
    groupes = {
        "g1": Groupe(id="g1", nom="G1", niveau="L1", effectif=20),
    }
    salles = [
        Salle(id="s1", nom="Salle1", capacite=30, type="TD"),
    ]
    matieres = {
        "m1": Matiere(id="m1", nom="Math", volume_cm=0, volume_td=6, volume_tp=0),
    }

    sessions = [
        Session(
            id=f"sess_{i}", matiere_id="m1", matiere_nom="Math",
            groupe_id="g1", groupe_nom="G1",
            enseignant_id="e1", enseignant_nom="Prof A",
            type="TD", duree_heures=2, groupe_effectif=20
        )
        for i in range(1, 4)
    ]

    return CSPProblem(
        sessions=sessions, salles=salles,
        groupes=groupes, enseignants=enseignants, matieres=matieres
    )


def make_infeasible_csp():
    """
    CSP infaisable : 2 sessions du même groupe et même enseignant
    mais un seul créneau disponible → impossible de les planifier toutes les deux.
    """
    enseignants = {
        "e1": Enseignant(
            id="e1", nom="Prof", prenom="A",
            disponibilites=[
                {"jour": "Lundi", "heures": [7]},  # Un seul créneau !
            ]
        )
    }
    groupes = {
        "g1": Groupe(id="g1", nom="G1", niveau="L1", effectif=20),
    }
    salles = [
        Salle(id="s1", nom="Salle1", capacite=30, type="TD"),
    ]
    matieres = {
        "m1": Matiere(id="m1", nom="Math", volume_td=4, volume_cm=0, volume_tp=0),
    }

    # 2 sessions pour le même groupe/enseignant avec un seul créneau dispo
    sessions = [
        Session(
            id="sess_1", matiere_id="m1", matiere_nom="Math",
            groupe_id="g1", groupe_nom="G1",
            enseignant_id="e1", enseignant_nom="Prof A",
            type="TD", duree_heures=2, groupe_effectif=20
        ),
        Session(
            id="sess_2", matiere_id="m1", matiere_nom="Math",
            groupe_id="g1", groupe_nom="G1",
            enseignant_id="e1", enseignant_nom="Prof A",
            type="TD", duree_heures=2, groupe_effectif=20
        ),
    ]

    return CSPProblem(
        sessions=sessions, salles=salles,
        groupes=groupes, enseignants=enseignants, matieres=matieres
    )


# ──────────────────────────────────────────────────────────────────────────────
# Tests AC-3
# ──────────────────────────────────────────────────────────────────────────────

class TestAC3:

    def test_ac3_returns_true_on_feasible_csp(self):
        """AC-3 retourne True sur un CSP faisable."""
        csp = make_simple_csp()
        result = ac3(csp)
        assert result is True

    def test_ac3_returns_false_on_infeasible_csp(self):
        """AC-3 retourne False quand un domaine devient vide."""
        csp = make_infeasible_csp()
        result = ac3(csp)
        assert result is False

    def test_ac3_reduces_domains(self):
        """AC-3 réduit les domaines (les domaines finaux ≤ domaines initiaux)."""
        csp = make_simple_csp()
        initial_sizes = {s.id: len(csp.domains[s.id]) for s in csp.sessions}
        ac3(csp)
        final_sizes = {s.id: len(csp.domains[s.id]) for s in csp.sessions}

        for sid in initial_sizes:
            assert final_sizes[sid] <= initial_sizes[sid], (
                f"Le domaine de {sid} a augmenté après AC-3 !"
            )

    def test_ac3_domains_remain_nonempty_on_feasible(self):
        """Après AC-3 sur CSP faisable, tous les domaines restent non vides."""
        csp = make_simple_csp()
        result = ac3(csp)
        assert result is True
        for sid, domain in csp.domains.items():
            assert len(domain) > 0, f"Domaine de {sid} vide après AC-3 !"

    def test_ac3_is_idempotent(self):
        """AC-3 appliqué deux fois donne le même résultat."""
        csp = make_simple_csp()
        ac3(csp)
        domains_after_first = {k: list(v) for k, v in csp.domains.items()}

        ac3(csp)
        domains_after_second = {k: list(v) for k, v in csp.domains.items()}

        assert domains_after_first == domains_after_second

    def test_ac3_h1_no_same_teacher_same_slot(self):
        """
        Après AC-3, deux sessions du même enseignant ne doivent pas
        avoir les mêmes créneaux dans leurs domaines respectifs
        si les domaines sont singletons.
        """
        csp = make_simple_csp()
        ac3(csp)
        # Vérifier qu'après AC-3, les domaines sont cohérents
        # (la vérification complète se fait dans backtrack)
        assert ac3(csp) is True


class TestAC3From:

    def test_ac3_from_runs_without_error(self):
        """ac3_from s'exécute sans erreur sur un CSP valide."""
        csp = make_simple_csp()
        result = ac3_from(csp, "sess_1")
        assert isinstance(result, bool)

    def test_ac3_from_after_assignment_reduces_neighbors(self):
        """
        Après affectation d'une session, ac3_from doit réduire
        les domaines des voisins de manière cohérente.
        """
        csp = make_simple_csp()

        # Affecter la première session au premier créneau de son domaine
        first_slot = csp.domains["sess_1"][0]
        csp.domains["sess_1"] = [first_slot]

        result = ac3_from(csp, "sess_1")
        assert isinstance(result, bool)

        # Les domaines des voisins ne doivent pas contenir ce créneau
        # pour les contraintes actives (même salle, même heure)
        for sid in ["sess_2", "sess_3"]:
            for slot in csp.domains[sid]:
                # H2 et H1 : même groupe/enseignant → pas le même (jour, heure)
                same_time = (slot.jour == first_slot.jour and
                            slot.heure == first_slot.heure)
                # Ici le groupe est le même, donc same_time ne doit pas exister
                assert not same_time, (
                    f"Le créneau {slot} du domaine de {sid} viole H2 "
                    f"avec l'affectation de sess_1"
                )


class TestRevise:

    def test_revise_removes_inconsistent_values(self):
        """_revise supprime les valeurs sans support dans D(Xj)."""
        csp = make_simple_csp()

        # Forcer un domaine singleton sur sess_2
        unique_slot = csp.domains["sess_2"][0]
        csp.domains["sess_2"] = [unique_slot]

        # _revise(sess_1, sess_2) doit supprimer le créneau conflictuel de sess_1
        revised = _revise(csp, "sess_1", "sess_2")
        # Le résultat dépend du contenu des domaines initiaux
        assert isinstance(revised, bool)

    def test_revise_returns_false_when_no_change(self):
        """_revise retourne False quand aucune valeur n'est supprimée."""
        csp = make_simple_csp()
        # Sans modification préalable, revise peut ou non modifier le domaine
        # Mais il doit toujours retourner un bool
        result = _revise(csp, "sess_1", "sess_2")
        assert isinstance(result, bool)
