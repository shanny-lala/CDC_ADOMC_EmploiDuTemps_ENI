import { PrismaClient } from '@prisma/client';
import bcrypt from 'bcryptjs';
import fs from 'fs';
import path from 'path';

const prisma = new PrismaClient();

async function main() {
  console.log('Seeding database...');

  // 1. Create Admin User
  const adminEmail = process.env.ADMIN_EMAIL || 'admin@eni.mg';
  const adminPassword = process.env.ADMIN_PASSWORD || 'admin123';
  const hashedPassword = await bcrypt.hash(adminPassword, 12);

  const admin = await prisma.utilisateur.upsert({
    where: { email: adminEmail },
    update: {},
    create: {
      email: adminEmail,
      password: hashedPassword,
      role: 'admin',
      nom: 'Admin',
      prenom: 'ENI'
    }
  });
  console.log(`Admin user created: ${admin.email}`);

  // 2. Load fictive data
  const dataPath = path.join(__dirname, '../../autoplan-solver/data/eni_fictive.json');
  if (!fs.existsSync(dataPath)) {
    console.log(`Fictive data file not found at ${dataPath}. Skipping data seed.`);
    return;
  }

  const rawData = fs.readFileSync(dataPath, 'utf-8');
  const data = JSON.parse(rawData);

  // Clear existing data to avoid duplicates during multiple seeds
  await prisma.affectation.deleteMany();
  await prisma.planning.deleteMany();
  await prisma.attribution.deleteMany();
  await prisma.matiere.deleteMany();
  await prisma.salle.deleteMany();
  await prisma.enseignant.deleteMany();
  await prisma.groupe.deleteMany();

  // Create Groupes
  const groupeIds: Record<string, string> = {};
  for (const g of data.groupes) {
    const groupe = await prisma.groupe.create({
      data: {
        nom: g.nom,
        niveau: g.niveau,
        filiere: g.filiere,
        effectif: g.effectif,
        semestre: g.semestre
      }
    });
    groupeIds[g.id] = groupe.id;
  }
  console.log(`Seeded ${data.groupes.length} groupes.`);

  // Create Enseignants
  const enseignantIds: Record<string, string> = {};
  for (const e of data.enseignants) {
    const enseignant = await prisma.enseignant.create({
      data: {
        nom: e.nom,
        prenom: e.prenom,
        departement: e.departement,
        heuresMax: e.heures_max,
        disponibilites: e.disponibilites
      }
    });
    enseignantIds[e.id] = enseignant.id;
  }
  console.log(`Seeded ${data.enseignants.length} enseignants.`);

  // Create Salles
  const salleIds: Record<string, string> = {};
  for (const s of data.salles) {
    const salle = await prisma.salle.create({
      data: {
        nom: s.nom,
        capacite: s.capacite,
        type: s.type,
        equipements: s.equipements,
        disponible: s.disponible
      }
    });
    salleIds[s.id] = salle.id;
  }
  console.log(`Seeded ${data.salles.length} salles.`);

  // Create Matieres
  const matiereIds: Record<string, string> = {};
  for (const m of data.matieres) {
    const matiere = await prisma.matiere.create({
      data: {
        nom: m.nom,
        code: m.code,
        volumeCm: m.volume_cm,
        volumeTd: m.volume_td,
        volumeTp: m.volume_tp
      }
    });
    matiereIds[m.id] = matiere.id;
  }
  console.log(`Seeded ${data.matieres.length} matieres.`);

  // Create Attributions
  let attributionsCount = 0;
  for (const a of data.attributions) {
    await prisma.attribution.create({
      data: {
        matiereId: matiereIds[a.matiere_id],
        groupeId: groupeIds[a.groupe_id],
        enseignantId: enseignantIds[a.enseignant_id],
        semestre: a.semestre
      }
    });
    attributionsCount++;
  }
  console.log(`Seeded ${attributionsCount} attributions.`);

  console.log('Database seeded successfully!');
}

main()
  .catch((e) => {
    console.error(e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
