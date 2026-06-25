import { Router, Request, Response } from 'express';
import prisma from '../config/prisma';
import { authenticate } from '../middleware/auth';
import { requireRole } from '../middleware/rbac';

const router = Router();

router.use(authenticate);

/**
 * @swagger
 * tags:
 *   name: Plannings
 *   description: Lecture et export des plannings générés
 */

router.get('/', requireRole(['admin']), async (req: Request, res: Response) => {
  const plannings = await prisma.planning.findMany({
    orderBy: { createdAt: 'desc' },
  });
  res.json(plannings);
});

router.get('/:id', async (req: Request, res: Response): Promise<any> => {
  const planning = await prisma.planning.findUnique({
    where: { id: req.params.id },
    include: {
      affectations: {
        include: { salle: true },
      },
    },
  });

  if (!planning) {
    return res.status(404).json({ error: 'Planning not found' });
  }

  res.json(planning);
});

router.get('/:id/groupe/:groupe_nom', async (req: Request, res: Response): Promise<any> => {
  const planning = await prisma.planning.findUnique({
    where: { id: req.params.id },
    include: {
      affectations: {
        where: { groupe: req.params.groupe_nom },
        include: { salle: true },
      },
    },
  });

  if (!planning) {
    return res.status(404).json({ error: 'Planning not found' });
  }

  res.json(planning);
});

router.get('/:id/enseignant/:enseignant_nom', async (req: Request, res: Response): Promise<any> => {
  const planning = await prisma.planning.findUnique({
    where: { id: req.params.id },
    include: {
      affectations: {
        where: { enseignant: req.params.enseignant_nom },
        include: { salle: true },
      },
    },
  });

  if (!planning) {
    return res.status(404).json({ error: 'Planning not found' });
  }

  res.json(planning);
});

// JSON Export
router.get('/:id/export/json', async (req: Request, res: Response): Promise<any> => {
  const planning = await prisma.planning.findUnique({
    where: { id: req.params.id },
    include: { affectations: { include: { salle: true } } },
  });

  if (!planning) {
    return res.status(404).json({ error: 'Planning not found' });
  }

  res.setHeader('Content-Type', 'application/json');
  res.setHeader('Content-Disposition', `attachment; filename=planning-${planning.id}.json`);
  res.send(JSON.stringify(planning, null, 2));
});

router.delete('/:id', requireRole(['admin']), async (req: Request, res: Response): Promise<any> => {
  try {
    await prisma.planning.delete({ where: { id: req.params.id } });
    res.status(204).send();
  } catch (error) {
    res.status(404).json({ error: 'Planning not found' });
  }
});

export default router;
