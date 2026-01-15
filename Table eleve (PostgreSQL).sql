CREATE TABLE eleve (
    id_eleve SERIAL PRIMARY KEY,

    -- =====================
    -- IDENTITÉ DE L'ÉLÈVE
    -- =====================
    matricule VARCHAR(50) UNIQUE NOT NULL,
    nom VARCHAR(100) NOT NULL,
    postnom VARCHAR(100),
    prenom VARCHAR(100) NOT NULL,
    sexe CHAR(1) CHECK (sexe IN ('M', 'F')),
    date_naissance DATE NOT NULL,
    lieu_naissance VARCHAR(150),
    nationalite VARCHAR(100),
    religion VARCHAR(100),
    etat_civil VARCHAR(50),

    -- =====================
    -- COORDONNÉES
    -- =====================
    adresse TEXT,
    ville VARCHAR(100),
    province VARCHAR(100),
    pays VARCHAR(100),
    telephone VARCHAR(20),
    email VARCHAR(150),

    -- =====================
    -- INFORMATIONS SCOLAIRES
    -- =====================
    niveau VARCHAR(50),              -- primaire, secondaire, universitaire
    classe VARCHAR(50),
    section VARCHAR(100),
    option VARCHAR(100),
    annee_scolaire VARCHAR(20),
    date_inscription DATE NOT NULL,
    statut VARCHAR(30) DEFAULT 'ACTIF' 
        CHECK (statut IN ('ACTIF', 'SUSPENDU', 'ABANDON', 'DIPLOME')),

    -- =====================
    -- INFORMATIONS DES PARENTS / TUTEURS
    -- =====================
    nom_pere VARCHAR(150),
    telephone_pere VARCHAR(20),
    profession_pere VARCHAR(100),

    nom_mere VARCHAR(150),
    telephone_mere VARCHAR(20),
    profession_mere VARCHAR(100),

    nom_tuteur VARCHAR(150),
    telephone_tuteur VARCHAR(20),
    relation_tuteur VARCHAR(50),

    -- =====================
    -- INFORMATIONS MÉDICALES
    -- =====================
    groupe_sanguin VARCHAR(5),
    allergies TEXT,
    maladies_chroniques TEXT,
    handicaps TEXT,

    -- =====================
    -- SÉCURITÉ & SUIVI
    -- =====================
    photo BYTEA,                     -- photo élève
    observations TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

