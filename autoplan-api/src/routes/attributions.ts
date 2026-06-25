import { Router, Request, Response } from 'express';
import { z } from 'zod';
import prisma from '../config/prisma';
import { validate } from '../middleware/validate';
import { authenticate } from '../middleware/auth';
import { requireRole } from '../middleware/rbac';

const router = Router();

router.use(authenticate);

const attributionSchema = z.object({
  body: z.object({
    matiereId: z.string().uuid(),
    groupeId: z.string().uuid(),
    enseignantId: z.string().uuid(),
    semestre: z.number().int().min(1).max(2).optional(),
  }),
});

/**
 * @swagger
 * tags:
 *   name: Attributions
 *   description: Gestion des attributions (Matière -> Groupe -> Enseignant)
 */

router.get('/', async (req: Request, res: Response) => {
  const attributions = await prisma.attribution.findMany({
    include: {
      matiere: true,
      groupe: true,
      enseignant: true,
    },
  });
  res.json(attributions);
});

router.post('/', requireRole(['admin']), validate(attributionSchema), async (req: Request, res: Response): Promise<any> => {
  try {
    const attribution = await prisma.attribution.create({
      data: req.body,
    });
    res.status(201).json(attribution);
  } catch (error: any) {
    if (error.code === 'P2002') {
      return res.status(409).json({ error: 'This attribution already exists for this semester' });
    }
    res.status(400).json({ error: 'Invalid data' });
  }
});

router.get('/:id', async (req: Request, res: Response): Promise<any> => {
  const attribution = await prisma.attribution.findUnique({
    where: { id: req.params.id },
    include: {
      matiere: true,
      groupe: true,
      enseignant: true,
    },
  });
  if (!attribution) return res.status(404).json({ error: 'Attribution not found' });
  res.json(attribution);
});

router.delete('/:id', requireRole(['admin']), async (req: Request, res: Response): Promise<any> => {
  try {
    await prisma.attribution.delete({ where: { id: req.params.id } });
    res.status(204).send();
  } catch (error) {
    res.status(404).json({ error: 'Attribution not found' });
  }
});

export default router;
