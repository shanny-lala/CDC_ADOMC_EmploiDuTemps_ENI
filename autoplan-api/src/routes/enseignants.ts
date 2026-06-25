import { Router, Request, Response } from 'express';
import { z } from 'zod';
import prisma from '../config/prisma';
import { validate } from '../middleware/validate';
import { authenticate } from '../middleware/auth';
import { requireRole } from '../middleware/rbac';

const router = Router();

router.use(authenticate);

const enseignantSchema = z.object({
  body: z.object({
    nom: z.string().min(1).max(100),
    prenom: z.string().min(1).max(100),
    departement: z.string().max(50).optional(),
    heuresMax: z.number().int().min(1).optional(),
    disponibilites: z.array(z.any()).optional(),
  }),
});

/**
 * @swagger
 * tags:
 *   name: Enseignants
 *   description: Gestion des enseignants
 */

router.get('/', async (req: Request, res: Response) => {
  const enseignants = await prisma.enseignant.findMany({
    orderBy: { createdAt: 'desc' },
  });
  res.json(enseignants);
});

router.post('/', requireRole(['admin']), validate(enseignantSchema), async (req: Request, res: Response) => {
  const enseignant = await prisma.enseignant.create({
    data: req.body,
  });
  res.status(201).json(enseignant);
});

router.get('/:id', async (req: Request, res: Response): Promise<any> => {
  const enseignant = await prisma.enseignant.findUnique({
    where: { id: req.params.id },
  });
  if (!enseignant) return res.status(404).json({ error: 'Enseignant not found' });
  res.json(enseignant);
});

router.put('/:id', requireRole(['admin', 'enseignant']), validate(enseignantSchema), async (req: Request, res: Response): Promise<any> => {
  // Enseignant can only edit their own
  if (req.user!.role === 'enseignant' && req.user!.id !== req.params.id) { // In real app, check refId
    return res.status(403).json({ error: 'Forbidden' });
  }

  try {
    const enseignant = await prisma.enseignant.update({
      where: { id: req.params.id },
      data: req.body,
    });
    res.json(enseignant);
  } catch (error) {
    res.status(404).json({ error: 'Enseignant not found' });
  }
});

router.delete('/:id', requireRole(['admin']), async (req: Request, res: Response): Promise<any> => {
  try {
    await prisma.attribution.deleteMany({ where: { enseignantId: req.params.id } });
    await prisma.enseignant.delete({ where: { id: req.params.id } });
    res.status(204).send();
  } catch (error) {
    res.status(404).json({ error: 'Enseignant not found' });
  }
});

export default router;
