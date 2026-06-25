-- CreateTable
CREATE TABLE "groupes" (
    "id" TEXT NOT NULL,
    "nom" VARCHAR(20) NOT NULL,
    "niveau" VARCHAR(5) NOT NULL,
    "filiere" VARCHAR(50),
    "effectif" INTEGER NOT NULL,
    "semestre" INTEGER NOT NULL DEFAULT 1,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "groupes_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "enseignants" (
    "id" TEXT NOT NULL,
    "nom" VARCHAR(100) NOT NULL,
    "prenom" VARCHAR(100) NOT NULL,
    "departement" VARCHAR(50),
    "heures_max" INTEGER NOT NULL DEFAULT 18,
    "disponibilites" JSONB NOT NULL DEFAULT '[]',
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "enseignants_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "salles" (
    "id" TEXT NOT NULL,
    "nom" VARCHAR(30) NOT NULL,
    "capacite" INTEGER NOT NULL,
    "type" VARCHAR(5) NOT NULL,
    "equipements" JSONB NOT NULL DEFAULT '[]',
    "disponible" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "salles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "matieres" (
    "id" TEXT NOT NULL,
    "nom" VARCHAR(100) NOT NULL,
    "code" VARCHAR(10),
    "volume_cm" INTEGER NOT NULL DEFAULT 0,
    "volume_td" INTEGER NOT NULL DEFAULT 0,
    "volume_tp" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "matieres_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "attributions" (
    "id" TEXT NOT NULL,
    "matiere_id" TEXT NOT NULL,
    "groupe_id" TEXT NOT NULL,
    "enseignant_id" TEXT NOT NULL,
    "semestre" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "attributions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "plannings" (
    "id" TEXT NOT NULL,
    "semestre" INTEGER NOT NULL,
    "annee" INTEGER NOT NULL,
    "statut" VARCHAR(20) NOT NULL,
    "score_qualite" INTEGER NOT NULL DEFAULT 0,
    "temps_resolution_ms" INTEGER NOT NULL DEFAULT 0,
    "algorithme" VARCHAR(100),
    "nb_backtracks" INTEGER NOT NULL DEFAULT 0,
    "nb_variables" INTEGER NOT NULL DEFAULT 0,
    "nb_sessions" INTEGER NOT NULL DEFAULT 0,
    "conflits" JSONB NOT NULL DEFAULT '[]',
    "parametres" JSONB NOT NULL DEFAULT '{}',
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "plannings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "affectations" (
    "id" TEXT NOT NULL,
    "planning_id" TEXT NOT NULL,
    "session_id" TEXT NOT NULL,
    "salle_id" TEXT NOT NULL,
    "matiere" VARCHAR(100) NOT NULL,
    "type" VARCHAR(5) NOT NULL,
    "groupe" VARCHAR(50) NOT NULL,
    "enseignant" VARCHAR(100) NOT NULL,
    "jour" VARCHAR(10) NOT NULL,
    "heure" INTEGER NOT NULL,
    "duree_heures" INTEGER NOT NULL DEFAULT 2,

    CONSTRAINT "affectations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "utilisateurs" (
    "id" TEXT NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "password" VARCHAR(255) NOT NULL,
    "role" VARCHAR(15) NOT NULL,
    "ref_id" TEXT,
    "nom" VARCHAR(100),
    "prenom" VARCHAR(100),
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "utilisateurs_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "matieres_code_key" ON "matieres"("code");

-- CreateIndex
CREATE UNIQUE INDEX "attributions_matiere_id_groupe_id_semestre_key" ON "attributions"("matiere_id", "groupe_id", "semestre");

-- CreateIndex
CREATE UNIQUE INDEX "affectations_planning_id_session_id_key" ON "affectations"("planning_id", "session_id");

-- CreateIndex
CREATE UNIQUE INDEX "utilisateurs_email_key" ON "utilisateurs"("email");

-- AddForeignKey
ALTER TABLE "attributions" ADD CONSTRAINT "attributions_matiere_id_fkey" FOREIGN KEY ("matiere_id") REFERENCES "matieres"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "attributions" ADD CONSTRAINT "attributions_groupe_id_fkey" FOREIGN KEY ("groupe_id") REFERENCES "groupes"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "attributions" ADD CONSTRAINT "attributions_enseignant_id_fkey" FOREIGN KEY ("enseignant_id") REFERENCES "enseignants"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "affectations" ADD CONSTRAINT "affectations_planning_id_fkey" FOREIGN KEY ("planning_id") REFERENCES "plannings"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "affectations" ADD CONSTRAINT "affectations_salle_id_fkey" FOREIGN KEY ("salle_id") REFERENCES "salles"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
