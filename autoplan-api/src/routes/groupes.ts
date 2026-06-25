import { Router, Request, Response } from 'express';
import { z } from 'zod';
import prisma from '../config/prisma';
import { validate } from '../middleware/validate';
import { authenticate } from '../middleware/auth';
import { requireRole } from '../middleware/rbac';

const router = Router();

// Protect all routes
router.use(authenticate);

const groupeSchema = z.object({
  body: z.object({
    nom: z.string().min(1).max(20),
    niveau: z.string().min(1).max(5),
    filiere: z.string().max(50).optional(),
    effectif: z.number().int().positive(),
    semestre: z.number().int().min(1).max(2),
  }),
});

/**
 * @swagger
 * tags:
 *   name: Groupes
 *   description: Gestion des groupes d'étudiants
 */

/**
 * @swagger
 * /api/groupes:
 *   get:
 *     summary: Liste tous les groupes
 *     tags: [Groupes]
 *     security:
 *       - bearerAuth: []
 *     responses:
 *       200:
 *         description: Liste des groupes
 */
router.get('/', async (req: Request, res: Response) => {
  const groupes = await prisma.groupe.findMany({
    orderBy: { createdAt: 'desc' },
  });
  res.json(groupes);
});

/**
 * @swagger
 * /api/groupes:
 *   post:
 *     summary: Créer un nouveau groupe
 *     tags: [Groupes]
 *     security:
 *       - bearerAuth: []
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             properties:
 *               nom:
 *                 type: string
 *               niveau:
 *                 type: string
 *               filiere:
 *                 type: string
 *               effectif:
 *                 type: integer
 *               semestre:
 *                 type: integer
 *     responses:
 *       201:
 *         description: Groupe créé
 */
router.post('/', requireRole(['admin']), validate(groupeSchema), async (req: Request, res: Response) => {
  const groupe = await prisma.groupe.create({
    data: req.body,
  });
  res.status(201).json(groupe);
});

/**
 * @swagger
 * /api/groupes/{id}:
 *   get:
 *     summary: Obtenir un groupe par ID
 *     tags: [Groupes]
 *     security:
 *       - bearerAuth: []
 *     parameters:
 *       - in: path
 *         name: id
 *         required: true
 *         schema:
 *           type: string
 *     responses:
 *       200:
 *         description: Détail du groupe
 *       404:
 *         description: Groupe non trouvé
 */
router.get('/:id', async (req: Request, res: Response): Promise<any> => {
  const groupe = await prisma.groupe.findUnique({
    where: { id: req.params.id },
  });
  if (!groupe) return res.status(404).json({ error: 'Groupe not found' });
  res.json(groupe);
});

/**
 * @swagger
 * /api/groupes/{id}:
 *   put:
 *     summary: Modifier un groupe
 *     tags: [Groupes]
 *     security:
 *       - bearerAuth: []
 *     parameters:
 *       - in: path
 *         name: id
 *         required: true
 *         schema:
 *           type: string
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             properties:
 *               nom:
 *                 type: string
 *               niveau:
 *                 type: string
 *               filiere:
 *                 type: string
 *               effectif:
 *                 type: integer
 *               semestre:
 *                 type: integer
 *     responses:
 *       200:
 *         description: Groupe modifié
 */
router.put('/:id', requireRole(['admin']), validate(groupeSchema), async (req: Request, res: Response): Promise<any> => {
  try {
    const groupe = await prisma.groupe.update({
      where: { id: req.params.id },
      data: req.body,
    });
    res.json(groupe);
  } catch (error) {
    res.status(404).json({ error: 'Groupe not found' });
  }
});

/**
 * @swagger
 * /api/groupes/{id}:
 *   delete:
 *     summary: Supprimer un groupe
 *     tags: [Groupes]
 *     security:
 *       - bearerAuth: []
 *     parameters:
 *       - in: path
 *         name: id
 *         required: true
 *         schema:
 *           type: string
 *     responses:
 *       204:
 *         description: Groupe supprimé
 */
router.delete('/:id', requireRole(['admin']), async (req: Request, res: Response): Promise<any> => {
  try {
    // Delete attributions first due to foreign key
    await prisma.attribution.deleteMany({ where: { groupeId: req.params.id } });
    await prisma.groupe.delete({ where: { id: req.params.id } });
    res.status(204).send();
  } catch (error) {
    res.status(404).json({ error: 'Groupe not found' });
  }
});

export default router;
