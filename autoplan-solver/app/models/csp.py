"""
CSP Data Structures — AutoPlan ENI
=================================
Fundamental data structures for modelling the timetabling problem as a CSP (X, D, C).
"""

from __future__ import annotations

from dataclasses import dataclass, field
from collections import defaultdict
from typing import Any, Callable, Dict, List, Set

# ──────────────────────────────────────────────────────────────────────────────
# Constants
# ──────────────────────────────────────────────────────────────────────────────
JOURS = ["Lundi", "Mardi", "Mercredi", "Jeudi", "Vendredi"]
HEURES = [7, 9, 11, 14, 16]  # 2‑hour slots: 7‑9, 9‑11, 11‑13, 14‑16, 16‑18
TYPES_COURS = ["CM", "TD", "TP"]

# ──────────────────────────────────────────────────────────────────────────────
# Core data classes
# ──────────────────────────────────────────────────────────────────────────────

@dataclass(frozen=True)
class TimeSlot:
    """Immutable CSP time‑slot.

    Supports both French (``jour``, ``heure``) and English (``day``, ``period``) naming styles.
    Also accepts optional ``id``, ``start``/``end`` for test convenience.
    """

    id: int = -1
    jour: str = ""
    heure: int = 0
    salle_id: str = ""

    def __init__(self, *, id: int | None = None, jour: str | None = None, heure: int | None = None,
                 day: str | None = None, period: int | None = None,
                 start: str | None = None, end: str | None = None,
                 salle_id: str = "") -> None:
        # Set identifier if provided
        object.__setattr__(self, "id", id if id is not None else -1)
        # Resolve legacy / test arguments for day/hour
        resolved_jour = day if day is not None else jour
        resolved_heure = period if period is not None else heure
        # If start/end provided, parse hour from start (e.g., "08:00")
        if resolved_jour is None and start is not None:
            resolved_jour = day if day is not None else start.split()[0]
        if resolved_heure is None and start is not None:
            try:
                resolved_heure = int(start.split(":")[0])
            except Exception:
                resolved_heure = None
        if resolved_jour is None or resolved_heure is None:
            raise TypeError("TimeSlot requires either (jour, heure) or (day, period) arguments")
        object.__setattr__(self, "jour", resolved_jour)
        object.__setattr__(self, "heure", resolved_heure)
        object.__setattr__(self, "salle_id", salle_id)

    def __repr__(self) -> str:
        return f"({self.jour} {self.heure}h, {self.salle_id})"


@dataclass
class Salle:
    """Classroom with capacity and type (CM, TD, TP)."""
    id: str
    nom: str
    capacite: int
    type: str  # CM, TD, TP
    equipements: List[str] = field(default_factory=list)
    disponible: bool = True

    def __repr__(self) -> str:
        return f"Salle({self.nom}, cap={self.capacite}, type={self.type})"


@dataclass
class Groupe:
    """Group of students."""
    id: str
    nom: str
    niveau: str  # L1, L2, L3, M1, M2
    filiere: str = ""
    effectif: int = 30
    semestre: int = 1

    def __repr__(self) -> str:
        return f"Groupe({self.nom}, eff={self.effectif})"


@dataclass
class Enseignant:
    """Teacher with availability and maximum weekly hours."""
    id: str
    nom: str
    prenom: str = ""
    departement: str = ""
    heures_max: int = 18
    disponibilites: List[Dict[str, Any]] = field(default_factory=list)
    # Example entry: {"jour": "Lundi", "heures": [7, 9, 11]}

    def est_disponible(self, jour: str, heure: int) -> bool:
        for d in self.disponibilites:
            if d["jour"] == jour and heure in d["heures"]:
                return True
        return False

    def get_creneaux_disponibles(self) -> List[tuple[str, int]]:
        cr = []
        for d in self.disponibilites:
            for h in d["heures"]:
                cr.append((d["jour"], h))
        return cr

    def __repr__(self) -> str:
        return f"Enseignant({self.nom} {self.prenom})"


@dataclass
class Matiere:
    """Course subject with hourly volumes for each type of class."""
    id: str
    nom: str
    code: str = ""
    volume_cm: int = 0
    volume_td: int = 0
    volume_tp: int = 0

    def __repr__(self) -> str:
        return (
            f"Matiere({self.nom}, CM={self.volume_cm}h, TD={self.volume_td}h, TP={self.volume_tp}h)"
        )


@dataclass
class Attribution:
    """Link between a subject, a group and a teacher."""
    id: str
    matiere_id: str
    groupe_id: str
    enseignant_id: str
    semestre: int = 1

    def __repr__(self) -> str:
        return f"Attribution({self.matiere_id} → {self.groupe_id} par {self.enseignant_id})"


@dataclass(init=False)
class Session:
    """A CSP variable representing a scheduled class session.

    The constructor accepts the production‑style arguments as well as the
    legacy test arguments (``teacher``, ``groupe``, ``salle``, ``duration``).
    """
    id: str
    matiere_id: str = ""
    matiere_nom: str = ""
    groupe_id: str = ""
    groupe_nom: str = ""
    enseignant_id: str = ""
    enseignant_nom: str = ""
    type: str = ""
    duree_heures: int = 2
    groupe_effectif: int = 30

    def __init__(self, *, id: str,
                 teacher: str | None = None, groupe: str | None = None,
                 salle: str | None = None, duration: int | None = None,
                 matiere_id: str | None = None, matiere_nom: str | None = None,
                 groupe_id: str | None = None, groupe_nom: str | None = None,
                 enseignant_id: str | None = None, enseignant_nom: str | None = None,
                 type: str | None = None, duree_heures: int | None = None,
                 groupe_effectif: int | None = None,
                 **legacy_kwargs):
        # Legacy test arguments handling
        if 'groupe' in legacy_kwargs and groupe is None:
            groupe = legacy_kwargs['groupe']
        if 'enseignant' in legacy_kwargs and teacher is None:
            teacher = legacy_kwargs['enseignant']
        if 'salle' in legacy_kwargs and salle is None:
            salle = legacy_kwargs['salle']
        if 'duration' in legacy_kwargs and duration is None:
            duration = legacy_kwargs['duration']

        self.id = id
        if teacher is not None:
            self.enseignant_id = teacher
        if groupe is not None:
            self.groupe_id = groupe
        # ``salle`` is ignored as per original comment – not stored in Session
        if duration is not None:
            self.duree_heures = duration
        if matiere_id is not None:
            self.matiere_id = matiere_id
        if matiere_nom is not None:
            self.matiere_nom = matiere_nom
        if groupe_id is not None:
            self.groupe_id = groupe_id
        if groupe_nom is not None:
            self.groupe_nom = groupe_nom
        if enseignant_id is not None:
            self.enseignant_id = enseignant_id
        if enseignant_nom is not None:
            self.enseignant_nom = enseignant_nom
        if type is not None:
            self.type = type
        if duree_heures is not None:
            self.duree_heures = duree_heures
        if groupe_effectif is not None:
            self.groupe_effectif = groupe_effectif

    def __repr__(self) -> str:
        return f"Session({self.matiere_nom} {self.type}, {self.groupe_nom}, {self.enseignant_nom})"


# ──────────────────────────────────────────────────────────────────────────────
# CSP Problem core class
# ──────────────────────────────────────────────────────────────────────────────

class CSPProblem:
    """Encapsulates the CSP: variables (sessions), domains and constraints.

    The constructor is tolerant to both the production API and the historic test
    API.  Keyword arguments ``variables``, ``rooms``, ``groups``, ``teachers``
    and ``subjects`` are mapped to the canonical attribute names.
    """

    def __init__(self,
                 sessions: List[Session] | None = None,
                 salles: List[Salle] | None = None,
                 groupes: Dict[str, Groupe] | None = None,
                 enseignants: Dict[str, Enseignant] | None = None,
                 matieres: Dict[str, Matiere] | None = None,
                 **kwargs):
        # Compatibility with the legacy test‑suite argument names
        if sessions is None and "variables" in kwargs:
            sessions = kwargs.pop("variables")
        if salles is None and "rooms" in kwargs:
            salles = kwargs.pop("rooms")
        if groupes is None and "groups" in kwargs:
            groupes = kwargs.pop("groups")
        if enseignants is None and "teachers" in kwargs:
            enseignants = kwargs.pop("teachers")
        if matieres is None and "subjects" in kwargs:
            matieres = kwargs.pop("subjects")

        self.sessions: List[Session] = sessions or []
        self.salles: List[Salle] = salles or []
        self.groupes: Dict[str, Groupe] = groupes or {}
        self.enseignants: Dict[str, Enseignant] = enseignants or {}
        self.matieres: Dict[str, Matiere] = matieres or {}

        # Quick lookup for sessions by id
        self.session_map: Dict[str, Session] = {s.id: s for s in self.sessions}

        # Domains – tests may provide them directly via ``domains`` keyword
        self.domains: Dict[str, List[TimeSlot]] = kwargs.get("domains", {})
        if not self.domains:
            self._init_domains()
        # Support legacy `timeslots` argument for tests
        if "timeslots" in kwargs:
            ts_list = kwargs.pop("timeslots")
            self.domains = {s.id: ts_list for s in self.sessions}

        # Current partial assignment
        self.assignment: Dict[str, TimeSlot] = {}

        # Cache for neighbor sets (used by AC‑3)
        self._neighbors_cache: Dict[str, Set[str]] | None = None

        # Optional binary‑constraint registry (used by custom tests)
        self._binary_constraints: Dict[tuple[str, str], Callable[[TimeSlot, TimeSlot], bool]] = {}

    # ---------------------------------------------------------------------
    # Domain initialisation
    # ---------------------------------------------------------------------
    def _init_domains(self) -> None:
        """Populate ``self.domains`` based on teacher availability and room
        compatibility.
        """
        for session in self.sessions:
            teacher = self.enseignants.get(session.enseignant_id)
            if teacher is None:
                self.domains[session.id] = []
                continue
            available = teacher.get_creneaux_disponibles()
            domain: List[TimeSlot] = []
            for salle in self.salles:
                if not salle.disponible:
                    continue
                if salle.capacite < session.groupe_effectif:
                    continue
                if not self._salle_compatible(session.type, salle.type):
                    continue
                for jour, heure in available:
                    domain.append(TimeSlot(jour=jour, heure=heure, salle_id=salle.id))
            self.domains[session.id] = domain

    @staticmethod
    def _salle_compatible(type_cours: str, type_salle: str) -> bool:
        if type_cours == "TP":
            return type_salle == "TP"
        if type_cours == "CM":
            return type_salle in ("CM", "TD")
        if type_cours == "TD":
            return type_salle in ("TD", "CM")
        return False

    # ---------------------------------------------------------------------
    # Constraint utilities
    # ---------------------------------------------------------------------
    def all_arcs(self) -> List[tuple[str, str]]:
        arcs: List[tuple[str, str]] = []
        n = len(self.sessions)
        for i in range(n):
            for j in range(i + 1, n):
                si = self.sessions[i]
                sj = self.sessions[j]
                if self._share_constraint(si, sj):
                    arcs.append((si.id, sj.id))
                    arcs.append((sj.id, si.id))
        return arcs

    def _share_constraint(self, si: Session, sj: Session) -> bool:
        # Hard constraints H1 (same teacher) and H2 (same group).
        # H3 (same room at same time) is enforced in is_consistent(), not here,
        # because we cannot know the room assignment at constraint-graph build time.
        if si.enseignant_id == sj.enseignant_id:
            return True
        if si.groupe_id == sj.groupe_id:
            return True
        return False  # No structural constraint between these two sessions

    def neighbors(self, session_id: str) -> Set[str]:
        if self._neighbors_cache is None:
            self._build_neighbors_cache()
        return self._neighbors_cache.get(session_id, set())

    def _build_neighbors_cache(self) -> None:
        self._neighbors_cache = defaultdict(set)
        n = len(self.sessions)
        for i in range(n):
            for j in range(i + 1, n):
                si = self.sessions[i]
                sj = self.sessions[j]
                if self._share_constraint(si, sj):
                    self._neighbors_cache[si.id].add(sj.id)
                    self._neighbors_cache[sj.id].add(si.id)

    # ---------------------------------------------------------------------
    # Consistency checks (hard + optional binary)
    # ---------------------------------------------------------------------
    def is_consistent(self, xi_id: str, val_i: TimeSlot, xj_id: str, val_j: TimeSlot) -> bool:
        si = self.session_map[xi_id]
        sj = self.session_map[xj_id]
        same_time = (val_i.jour == val_j.jour and val_i.heure == val_j.heure)
        if same_time:
            if si.enseignant_id == sj.enseignant_id:
                return False
            if si.groupe_id == sj.groupe_id:
                return False
            if val_i.salle_id == val_j.salle_id:
                return False
        # Evaluate any registered binary constraints
        key = (xi_id, xj_id)
        if key in self._binary_constraints:
            if not self._binary_constraints[key](val_i, val_j):
                return False
        # Also check the reverse direction if a constraint was added that way
        rev_key = (xj_id, xi_id)
        if rev_key in self._binary_constraints:
            if not self._binary_constraints[rev_key](val_j, val_i):
                return False
        return True

    def is_consistent_with_assignment(self, var_id: str, value: TimeSlot, assignment: Dict[str, TimeSlot]) -> bool:
        for other_id, other_val in assignment.items():
            if other_id == var_id:
                continue
            if not self.is_consistent(var_id, value, other_id, other_val):
                return False
        return True

    # ---------------------------------------------------------------------
    # Helper methods used by solvers
    # ---------------------------------------------------------------------
    def get_unassigned(self, assignment: Dict[str, TimeSlot]) -> List[str]:
        assigned = set(assignment.keys())
        return [s.id for s in self.sessions if s.id not in assigned]

    def degree(self, var_id: str) -> int:
        return len(self.neighbors(var_id))

    def copy_domains(self) -> Dict[str, List[TimeSlot]]:
        return {k: list(v) for k, v in self.domains.items()}

    def restore_domains(self, saved: Dict[str, List[TimeSlot]]) -> None:
        self.domains = saved

    # ---------------------------------------------------------------------
    # Binary‑constraint registration (used by custom tests)
    # ---------------------------------------------------------------------
    def add_binary_constraint(self, var1: str, var2: str, func: Callable[[TimeSlot, TimeSlot], bool]) -> None:
        """Register a custom binary constraint between ``var1`` and ``var2``.
        ``func`` receives the two :class:`TimeSlot` objects and must return ``True``
        if the pair satisfies the user‑defined condition.
        """
        self._binary_constraints[(var1, var2)] = func

    # ---------------------------------------------------------------------
    # Representation
    # ---------------------------------------------------------------------
    def __repr__(self) -> str:
        return (
            f"CSP(sessions={len(self.sessions)}, salles={len(self.salles)}, "
            f"domain_sizes=[{', '.join(str(len(d)) for d in self.domains.values())}])"
        )
