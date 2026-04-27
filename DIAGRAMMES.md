# 📊 Diagrammes de la Plateforme de Jumelage

## 1. 🔍 Diagramme de Séquence: Rechercher un binôme

**Flux:**
1. **Étudiant A** initie la recherche avec domaine (niveau, spécialité)
2. **Système** envoie une requête à la **Base de données**: `SELECT étudiants WHERE spécialité=...`
3. **Base de données** retourne la **liste des candidats**
4. **Système** affiche les profils de chaque étudiant
5. **Étudiant B** peut être contacté par **Étudiant A**

**Points clés:**
- Recherche filtrée par domaine et niveau
- Affichage des profils candidats
- Possibilité de contacter un étudiant

**URL dans l'app:** `/etudiant/rechercher-binome`

---

## 2. 📝 Diagramme de Séquence: S'inscrire

**Flux:**
1. **Utilisateur** remplit le formulaire d'inscription
2. **Interface** valide les données
3. **Système** vérifie si l'email existe
4. **Base de données** crée le nouvel utilisateur
5. **Système** crée un profil utilisateur
6. **Utilisateur** reçoit une confirmation d'inscription

**Points clés:**
- Vérification de l'email unique
- Création automatique du profil
- Support pour étudiants et entreprises

**URL dans l'app:** `/auth/register`

---

## 3. 🏆 Diagramme de Séquence: Rechercher une offre

**Flux:**
1. **Étudiant** recherche des offres avec critères (domaine, niveau)
2. **Interface** soumet les critères
3. **Système** filtre les offres
4. **Base de données** retourne les offres: `SELECT offres WHERE...`
5. **Interface** affiche les résultats
6. **Étudiant** peut sélectionner une offre

**Points clés:**
- Filtrage par domaine et niveau
- Affichage des offres disponibles
- Possibilité de consulter les détails

**URL dans l'app:** `/etudiant/offres`

---

## 4. 💬 Diagramme de Séquence: Messagerie

**Flux:**
1. **Étudiant** envoie un message (contenu, destinataire)
2. **Interface** soumet le message
3. **Système** sauvegarde le message
4. **Base de données** enregistre le message: `INSERT INTO messages`
5. **Système** notifie le destinataire
6. **Étudiant B** lit ses messages
7. **Système** retourne l'historique des messages

**Points clés:**
- Enregistrement du message en BD
- Notification du destinataire
- Historique des messages trié par date

**URL dans l'app:** `/etudiant/messages`

---

## 5. 🗂️ Diagramme de Classes: Architecture du Système

### Hiérarchie des Utilisateurs

```
Utilisateur (abstract)
├── Admin
│   ├── gererUtilisateurs()
│   └── gererSysteme()
├── Étudiant
│   ├── niveau: String
│   ├── specialite: String
│   ├── rechercherOffreStage()
│   ├── rechercherBinome()
│   ├── envoyerMessage()
│   └── gererProfil()
└── Entreprise
    ├── nomEntreprise: String
    ├── secteur: String
    ├── publierOffre()
    └── consulterCandidatures()
```

### Associations

- **Utilisateur** → **Profil** (1 à 1)
- **Utilisateur** → **Messages** (1 à N)
- **Étudiant** → **Étudiant** (N à N - binômes)
- **Entreprise** → **OffreStage** (1 à N)
- **OffreStage** → **DemandeStage** (1 à N)
- **Étudiant** → **DemandeStage** (1 à N)

---

## 📱 Pages et Fonctionnalités Correspondantes

| Diagramme | Fonctionnalité | Page | URL |
|-----------|----------------|------|-----|
| Rechercher binôme | Trouver un partenaire | Recherche Binôme | `/etudiant/rechercher-binome` |
| S'inscrire | Créer un compte | Inscription | `/auth/register` |
| Rechercher offre | Consulter les offres | Offres de Stage | `/etudiant/offres` |
| Messagerie | Communiquer | Messages | `/etudiant/messages` |
| Tableau de bord | Vue principale | Dashboard | `/etudiant/dashboard` |

---

## 🔄 Flux Utilisateur Complet

### Pour un Étudiant:

1. **S'inscrire** → `/auth/register`
2. **Se connecter** → `/auth/login`
3. **Tableau de bord** → `/etudiant/dashboard`
4. **Chercher un binôme** → `/etudiant/rechercher-binome`
5. **Ajouter un binôme** → `/etudiant/ajouter-binome/{id}`
6. **Consulter les offres** → `/etudiant/offres`
7. **Postuler à une offre** → `/etudiant/postuler/{id}`
8. **Consulter les messages** → `/etudiant/messages`
9. **Envoyer un message** → `/etudiant/envoyer-message/{id}`
10. **Gérer le profil** → `/etudiant/profil`

### Pour une Entreprise:

1. **S'inscrire** → `/auth/register`
2. **Se connecter** → `/auth/login`
3. **Tableau de bord** → `/entreprise/dashboard`
4. **Créer une offre** → `/entreprise/creer-offre`
5. **Consulter les candidatures** → `/entreprise/candidatures`
6. **Accepter/Rejeter candidature** → `/entreprise/accepter-candidature/{id}`
7. **Gérer le profil** → `/entreprise/profil`

---

## 📊 Détails des Entités

### Utilisateur
```php
- id: int (PK)
- nom: string
- email: string (UNIQUE)
- motDePasse: string (hashé)
- roles: array
- type: string (SINGLE_TABLE inheritance)
```

### Étudiant (extends Utilisateur)
```php
- niveau: string (L1, L2, L3, M1, M2)
- specialite: string
- binomes: Collection<Etudiant>
- demandes: Collection<DemandeStage>
```

### Entreprise (extends Utilisateur)
```php
- nomEntreprise: string
- secteur: string
- offres: Collection<OffreStage>
```

### Profil
```php
- id: int (PK)
- utilisateur_id: int (FK, UNIQUE)
- cv: string
- informations: string
```

### Messages
```php
- id: int (PK)
- auteur_id: int (FK)
- destinataire_id: int (FK)
- dateEnvoi: DateTime
- contenu: string
```

### OffreStage
```php
- id: int (PK)
- entreprise_id: int (FK)
- titre: string
- description: string
- datePublication: DateTime
- demandes: Collection<DemandeStage>
```

### DemandeStage
```php
- id: int (PK)
- etudiant_id: int (FK)
- offre_id: int (FK)
- dateCreation: DateTime
- statut: string (en attente, acceptée, rejetée)
```

---

## 🎯 Cas d'Usage

### Cas 1: Recherche de Binôme
- **Acteur:** Étudiant
- **Objectif:** Trouver un partenaire
- **Résultat:** Création d'une association binôme

### Cas 2: Inscription
- **Acteur:** Nouvel utilisateur
- **Objectif:** Créer un compte
- **Résultat:** Nouvel utilisateur avec profil créé

### Cas 3: Recherche d'Offres
- **Acteur:** Étudiant
- **Objectif:** Consulter les offres disponibles
- **Résultat:** Liste des offres filtrées

### Cas 4: Messagerie
- **Acteur:** Utilisateur
- **Objectif:** Communiquer
- **Résultat:** Message enregistré et notification

---

## 🔐 Sécurité

- Hashage des mots de passe avec bcrypt
- Sessions PHP pour la gestion d'authentification
- Validation des données en formulaire
- Protection CSRF (à implémenter)
- Autorisation basée sur les rôles

---

## 💾 Base de Données

L'application utilise **SQLite** pour la persistance des données:
- **Fichier:** `var/jumelage.db`
- **Migration:** Version20260421000000
- **Driver:** PDO SQLite

---

## 🚀 À Faire (Améliorations Futures)

- [ ] Système de recherche avancée
- [ ] Notifications en temps réel
- [ ] Système d'évaluation/notation
- [ ] Recommandations intelligentes
- [ ] Intégration avec réseaux sociaux
- [ ] API REST
- [ ] Application mobile
- [ ] Paiements en ligne
- [ ] Calendrier de stages
- [ ] Forum de discussion

