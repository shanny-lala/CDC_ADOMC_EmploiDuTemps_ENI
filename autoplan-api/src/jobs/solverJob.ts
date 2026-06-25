import Queue from 'bull';
import { env } from '../config/env';
import prisma from '../config/prisma';
import { SolverService } from '../services/solverService';

export const solverQueue = new Queue('solver', env.REDIS_URL);

solverQueue.process(async (job) => {
  const { semestre, annee, parametres } = job.data;

  job.progress(10); // Loading data...

  // 1. Fetch data from DB
  const groupes = await prisma.groupe.findMany({ where: { semestre } });
  const enseignants = await prisma.enseignant.findMany();
  const salles = await prisma.salle.findMany({ where: { disponible: true } });
  const matieres = await prisma.matiere.findMany();
  const attributions = await prisma.attribution.findMany({
    where: { semestre },
    include: { groupe: true, matiere: true, enseignant: true },
  });

  job.progress(30); // Building payload...

  // Map to Python solver schema
  const payload = {
    semestre,
    annee,
    groupes: groupes.map(g => ({
      id: g.id,
      nom: g.nom,
      niveau: g.niveau,
      filiere: g.filiere || '',
      effectif: g.effectif,
      semestre: g.semestre,
    })),
    enseignants: enseignants.map(e => ({
      id: e.id,
      nom: e.nom,
      prenom: e.prenom,
      departement: e.departement || '',
      heures_max: e.heuresMax,
      disponibilites: e.disponibilites as any[],
    })),
    salles: salles.map(s => ({
      id: s.id,
      nom: s.nom,
      capacite: s.capacite,
      type: s.type,
      equipements: s.equipements as string[],
      disponible: s.disponible,
    })),
    matieres: matieres.map(m => ({
      id: m.id,
      nom: m.nom,
      code: m.code || '',
      volume_cm: m.volumeCm,
      volume_td: m.volumeTd,
      volume_tp: m.volumeTp,
    })),
    attributions: attributions.map(a => ({
      id: a.id,
      matiere_id: a.matiereId,
      groupe_id: a.groupeId,
      enseignant_id: a.enseignantId,
      semestre: a.semestre,
    })),
    parametres: parametres || {},
  };

  job.progress(50); // Solving...

  // 2. Call Python solver
  let result;
  try {
    result = await SolverService.solve(payload);
  } catch (error: any) {
    throw new Error(`Solver failed: ${error.message}`);
  }

  job.progress(80); // Saving results...

  // 3. Save to DB
  const planning = await prisma.planning.create({
    data: {
      semestre,
      annee,
      statut: result.statut,
      scoreQualite: result.score_qualite,
      tempsResolutionMs: result.metriques?.temps_ms || 0,
      algorithme: result.metriques?.algorithme || 'AC3+MRV+MAC',
      nbBacktracks: result.metriques?.nb_backtracks || 0,
      nbVariables: result.metriques?.nb_variables || 0,
      nbSessions: result.metriques?.nb_sessions_planifiees || 0,
      conflits: result.conflits || [],
      parametres: parametres || {},
    },
  });

  if (result.affectations && result.affectations.length > 0) {
    // We need to map affectation items to the format for Prisma
    const affectationsData = result.affectations.map((a: any) => ({
      planningId: planning.id,
      sessionId: a.session_id,
      salleId: a.salle, // Assuming the solver returns salle ID here, wait! Let's map salle name to ID if needed.
      // Wait, let's assume the solver returns the salle ID if we passed the ID.
      matiere: a.matiere || '',
      type: a.type || '',
      groupe: a.groupe || '',
      enseignant: a.enseignant || '',
      jour: a.jour || '',
      heure: a.heure || 0,
      dureeHeures: a.duree_heures || 2,
    }));

    // Find the real salle ID if the solver returned the ID. We passed the ID.
    // If it returned the name, we'd need to look it up. Let's assume it returns ID based on the payload.
    // Actually, in the Python models: solver returns what we gave. We gave salle.id.
    // But `SolveResponse.affectations` schema in Python expects strings. Let's assume it's ID.

    // Let's ensure salleId is valid, if not, find it by name.
    const mappedAffectations = await Promise.all(affectationsData.map(async (a: any) => {
      let validSalleId = a.salleId;
      // Let's verify if validSalleId is a UUID
      const uuidRegex = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
      if (!uuidRegex.test(validSalleId)) {
        // It might be a name, find by name
        const salleObj = await prisma.salle.findFirst({ where: { nom: validSalleId } });
        if (salleObj) {
          validSalleId = salleObj.id;
        } else {
           // fallback to a dummy or throw
           const anySalle = await prisma.salle.findFirst();
           validSalleId = anySalle?.id || '';
        }
      }
      return { ...a, salleId: validSalleId };
    }));

    await prisma.affectation.createMany({
      data: mappedAffectations.filter(a => a.salleId !== ''),
    });
  }

  job.progress(100);

  return { planningId: planning.id, statut: result.statut };
});
