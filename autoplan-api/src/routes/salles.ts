import { Router, Request, Response } from 'express';
import { z } from 'zod';
import prisma from '../config/prisma';
import { validate } from '../middleware/validate';
import { authenticate } from '../middleware/auth';
import { requireRole } from '../middleware/rbac';

const router = Router();

router.use(authenticate);

const salleSchema = z.object({
  body: z.object({
    nom: z.string().min(1).max(30),
    capacite: z.number().int().positive(),
    type: z.enum(['CM', 'TD', 'TP']),
    equipements: z.array(z.string()).optional(),
    disponible: z.boolean().optional(),
  }),
});

/**
 * @swagger
 * tags:
 *   name: Salles
 *   description: Gestion des salles
 */

router.get('/', async (req: Request, res: Response) => {
  const salles = await prisma.salle.findMany();
  res.json(salles);
});

router.post('/', requireRole(['admin']), validate(salleSchema), async (req: Request, res: Response) => {
  const salle = await prisma.salle.create({
    data: req.body,
  });
  res.status(201).json(salle);
});

router.get('/:id', async (req: Request, res: Response): Promise<any> => {
  const salle = await prisma.salle.findUnique({
    where: { id: req.params.id },
  });
  if (!salle) return res.status(404).json({ error: 'Salle not found' });
  res.json(salle);
});

router.put('/:id', requireRole(['admin']), validate(salleSchema), async (req: Request, res: Response): Promise<any> => {
  try {
    const salle = await prisma.salle.update({
      where: { id: req.params.id },
      data: req.body,
    });
    res.json(salle);
  } catch (error) {
    res.status(404).json({ error: 'Salle not found' });
  }
});

router.delete('/:id', requireRole(['admin']), async (req: Request, res: Response): Promise<any> => {
  try {
    await prisma.salle.delete({ where: { id: req.params.id } });
    res.status(204).send();
  } catch (error) {
    res.status(404).json({ error: 'Salle not found' });
  }
});

export default router;
