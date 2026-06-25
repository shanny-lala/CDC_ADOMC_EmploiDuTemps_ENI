import { Router, Request, Response } from 'express';
import { z } from 'zod';
import { solverQueue } from '../jobs/solverJob';
import { authenticate } from '../middleware/auth';
import { requireRole } from '../middleware/rbac';
import { validate } from '../middleware/validate';
import prisma from '../config/prisma';

const router = Router();

router.use(authenticate);

const solveRequestSchema = z.object({
  body: z.object({
    semestre: z.number().int().min(1).max(2),
    annee: z.number().int(),
    parametres: z.object({
      timeout_seconds: z.number().int().optional(),
      enable_soft_constraints: z.boolean().optional(),
      prefer_morning_cm: z.boolean().optional(),
      max_consecutive_hours: z.number().int().optional(),
    }).optional(),
  }),
});

/**
 * @swagger
 * tags:
 *   name: Solver
 *   description: Gestion de la résolution CSP
 */

/**
 * @swagger
 * /api/solver/solve:
 *   post:
 *     summary: Lancer une résolution CSP
 *     tags: [Solver]
 *     security:
 *       - bearerAuth: []
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             properties:
 *               semestre:
 *                 type: integer
 *               annee:
 *                 type: integer
 *               parametres:
 *                 type: object
 *     responses:
 *       202:
 *         description: Résolution démarrée, retourne un job_id
 */
router.post('/solve', requireRole(['admin']), validate(solveRequestSchema), async (req: Request, res: Response) => {
  const { semestre, annee, parametres } = req.body;

  const job = await solverQueue.add({
    semestre,
    annee,
    parametres,
  });

  res.status(202).json({ job_id: job.id, message: 'Resolution started in background' });
});

/**
 * @swagger
 * /api/solver/status/{job_id}:
 *   get:
 *     summary: Vérifier le statut de la résolution
 *     tags: [Solver]
 *     security:
 *       - bearerAuth: []
 *     parameters:
 *       - in: path
 *         name: job_id
 *         required: true
 *         schema:
 *           type: string
 *     responses:
 *       200:
 *         description: Statut du job
 */
router.get('/status/:job_id', requireRole(['admin']), async (req: Request, res: Response): Promise<any> => {
  const job = await solverQueue.getJob(req.params.job_id);

  if (!job) {
    return res.status(404).json({ error: 'Job not found' });
  }

  const state = await job.getState();
  const progress = job.progress();

  res.json({
    job_id: job.id,
    statut: state === 'completed' ? 'DONE' : state === 'failed' ? 'FAILED' : 'RUNNING',
    progression: progress,
    result: job.returnvalue,
    error: job.failedReason,
  });
});

/**
 * @swagger
 * /api/solver/result/{planning_id}:
 *   get:
 *     summary: Récupérer le résultat complet (affectations)
 *     tags: [Solver]
 *     security:
 *       - bearerAuth: []
 *     parameters:
 *       - in: path
 *         name: planning_id
 *         required: true
 *         schema:
 *           type: string
 *     responses:
 *       200:
 *         description: Détail du planning et affectations
 */
router.get('/result/:planning_id', requireRole(['admin']), async (req: Request, res: Response): Promise<any> => {
  const planning = await prisma.planning.findUnique({
    where: { id: req.params.planning_id },
    include: { affectations: true },
  });

  if (!planning) {
    return res.status(404).json({ error: 'Planning not found' });
  }

  res.json(planning);
});

export default router;
