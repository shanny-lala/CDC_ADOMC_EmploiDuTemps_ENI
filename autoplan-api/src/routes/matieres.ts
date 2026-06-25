import { Router, Request, Response } from 'express';
import { z } from 'zod';
import prisma from '../config/prisma';
import { validate } from '../middleware/validate';
import { authenticate } from '../middleware/auth';
import { requireRole } from '../middleware/rbac';

const router = Router();

router.use(authenticate);

const matiereSchema = z.object({
  body: z.object({
    nom: z.string().min(1).max(100),
    code: z.string().max(10).optional(),
    volumeCm: z.number().int().min(0).optional(),
    volumeTd: z.number().int().min(0).optional(),
    volumeTp: z.number().int().min(0).optional(),
  }),
});

/**
 * @swagger
 * tags:
 *   name: Matieres
 *   description: Gestion des matières
 */

router.get('/', async (req: Request, res: Response) => {
  const matieres = await prisma.matiere.findMany();
  res.json(matieres);
});

router.post('/', requireRole(['admin']), validate(matiereSchema), async (req: Request, res: Response) => {
  const matiere = await prisma.matiere.create({
    data: req.body,
  });
  res.status(201).json(matiere);
});

router.get('/:id', async (req: Request, res: Response): Promise<any> => {
  const matiere = await prisma.matiere.findUnique({
    where: { id: req.params.id },
  });
  if (!matiere) return res.status(404).json({ error: 'Matiere not found' });
  res.json(matiere);
});

router.put('/:id', requireRole(['admin']), validate(matiereSchema), async (req: Request, res: Response): Promise<any> => {
  try {
    const matiere = await prisma.matiere.update({
      where: { id: req.params.id },
      data: req.body,
    });
    res.json(matiere);
  } catch (error) {
    res.status(404).json({ error: 'Matiere not found' });
  }
});

router.delete('/:id', requireRole(['admin']), async (req: Request, res: Response): Promise<any> => {
  try {
    await prisma.attribution.deleteMany({ where: { matiereId: req.params.id } });
    await prisma.matiere.delete({ where: { id: req.params.id } });
    res.status(204).send();
  } catch (error) {
    res.status(404).json({ error: 'Matiere not found' });
  }
});

export default router;
