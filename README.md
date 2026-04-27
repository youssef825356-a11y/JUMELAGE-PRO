# 🎓 Plateforme de Jumelage d'Étudiants

Une application web complète pour mettre en relation les étudiants et les entreprises.

## 🚀 Fonctionnalités

### Pour les Étudiants
- 🔍 **Recherche de binômes** - Trouvez des étudiants compatibles pour vos projets
- 💼 **Offres de stage** - Consultez et postulez aux offres publisées par les entreprises
- 💬 **Messagerie** - Communiquez avec vos binômes et les entreprises
- 👤 **Profil** - Créez et gérez votre profil avec CV et informations

### Pour les Entreprises
- 📢 **Publication d'offres** - Publiez des offres de stage
- 👥 **Gestion des candidatures** - Acceptez ou rejetez les candidatures
- 👤 **Profil d'entreprise** - Gérez les informations de votre entreprise

### Pour les Administrateurs
- 🔧 **Gestion système** - Administrez l'application

## 📋 Prérequis

- PHP 8.2+
- Composer
- SQLite (inclus dans PHP)

## ⚙️ Installation

### 1. Cloner le projet
```bash
cd c:\Users\ADMIN\proje_a
```

### 2. Installer les dépendances
```bash
composer install
```

### 3. Configurer la base de données
Le fichier `.env` configure automatiquement SQLite:
```
DATABASE_URL="sqlite:///%kernel.project_dir%/var/jumelage.db"
```

### 4. Créer la base de données
```bash
php bin/console doctrine:database:create
php bin/console doctrine:migrations:migrate
```

### 5. Démarrer le serveur
```bash
php bin/console server:run
```

L'application sera accessible sur: **http://localhost:8000**

## 🗂️ Structure du Projet

```
src/
├── Controller/        # Contrôleurs (Auth, Etudiant, Entreprise)
├── Entity/           # Entités Doctrine (Utilisateur, Etudiant, Entreprise, etc.)
└── Repository/       # Repositories (requêtes BD)

config/
├── packages/         # Configuration des bundles
└── routes/           # Définition des routes

templates/
├── base.html.twig    # Template de base
├── home/             # Pages d'accueil
├── auth/             # Authentification
├── etudiant/         # Pages étudiants
└── entreprise/       # Pages entreprises

var/
└── jumelage.db       # Base de données SQLite

migrations/           # Migrations Doctrine
```

## 🔐 Authentification

### Créer un compte Étudiant
1. Cliquez sur "Inscription"
2. Sélectionnez "Étudiant"
3. Remplissez les informations: nom, email, mot de passe, niveau, spécialité
4. Cliquez sur "S'inscrire"

### Créer un compte Entreprise
1. Cliquez sur "Inscription"
2. Sélectionnez "Entreprise"
3. Remplissez les informations: nom, email, mot de passe, nom d'entreprise, secteur
4. Cliquez sur "S'inscrire"

### Se connecter
1. Cliquez sur "Connexion"
2. Entrez votre email et mot de passe
3. Cliquez sur "Se connecter"

## 🎯 Cas d'Usage

### Scénario 1: Trouver un binôme
1. Se connecter en tant qu'étudiant
2. Cliquer sur "Chercher un binôme"
3. Filtrer par niveau et spécialité
4. Cliquer sur "Ajouter comme binôme"

### Scénario 2: Consulter les offres de stage
1. Se connecter en tant qu'étudiant
2. Cliquer sur "Offres de stage"
3. Cliquer sur "Postuler" pour postuler

### Scénario 3: Publier une offre de stage
1. Se connecter en tant qu'entreprise
2. Cliquer sur "Tableau de bord"
3. Cliquer sur "Créer une offre"
4. Remplir le titre et la description
5. Cliquer sur "Publier l'offre"

### Scénario 4: Gérer les candidatures
1. Se connecter en tant qu'entreprise
2. Cliquer sur "Candidatures"
3. Cliquer sur "Accepter" ou "Rejeter" pour chaque candidature

## 📊 Modèle de Données

```
Utilisateur
├── Admin (hérite de Utilisateur)
├── Etudiant (hérite de Utilisateur)
│   └── Binômes (many-to-many avec Etudiant)
│   └── Demandes (one-to-many avec DemandeStage)
└── Entreprise (hérite de Utilisateur)
    └── Offres (one-to-many avec OffreStage)

Profil (one-to-one avec Utilisateur)

Messages (many-to-one avec Utilisateur)

OffreStage (many-to-one avec Entreprise)
└── Demandes (one-to-many avec DemandeStage)

DemandeStage
├── Étudiant (many-to-one avec Etudiant)
└── Offre (many-to-one avec OffreStage)
```

## 🛠️ Commandes Utiles

```bash
# Créer la base de données
php bin/console doctrine:database:create

# Exécuter les migrations
php bin/console doctrine:migrations:migrate

# Créer une migration
php bin/console make:migration

# Vider la base de données
php bin/console doctrine:database:drop --force

# Recréer la base de données
php bin/console doctrine:database:drop --force && php bin/console doctrine:database:create && php bin/console doctrine:migrations:migrate

# Afficher les routes
php bin/console debug:router
```

## 🔄 Routes Principales

### Authentification
- `GET  /auth/register` - Formulaire d'inscription
- `POST /auth/register` - Traiter l'inscription
- `GET  /auth/login` - Formulaire de connexion
- `POST /auth/login` - Traiter la connexion
- `GET  /auth/logout` - Se déconnecter

### Étudiants
- `GET /etudiant/dashboard` - Tableau de bord
- `GET /etudiant/rechercher-binome` - Rechercher un binôme
- `GET /etudiant/offres` - Lister les offres
- `GET /etudiant/messages` - Consulter les messages
- `GET /etudiant/profil` - Consulter le profil

### Entreprises
- `GET /entreprise/dashboard` - Tableau de bord
- `GET /entreprise/creer-offre` - Créer une offre
- `GET /entreprise/candidatures` - Lister les candidatures
- `GET /entreprise/profil` - Consulter le profil

## 📝 Utilisateurs de Test

Vous pouvez créer vos propres comptes via l'interface d'inscription, ou modifier directement la base de données.

## 🐛 Troubleshooting

### La base de données n'est pas créée
```bash
php bin/console doctrine:database:create
php bin/console doctrine:migrations:migrate
```

### Les styles ne s'affichent pas
Les styles CSS sont inclus directement dans `base.html.twig`. Vérifiez que le fichier est bien accessible.

### Erreur de connexion
Vérifiez que votre email et mot de passe sont corrects.

## 📄 Licence

Propriétaire - Tous droits réservés

## 👥 Auteur

Créé en 2026 pour la plateforme de jumelage d'étudiants.
