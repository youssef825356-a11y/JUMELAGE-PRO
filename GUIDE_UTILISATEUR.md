# 🎓 Guide Utilisateur - Plateforme de Jumelage d'Étudiants

## 🚀 Démarrage Rapide

### Installation (5 minutes)

**Windows:**
```bash
cd c:\Users\ADMIN\proje_a
setup.bat
```

**Linux/Mac:**
```bash
cd c:\Users\ADMIN\proje_a
chmod +x setup.sh
./setup.sh
```

**Manuel:**
```bash
composer install
php bin/console doctrine:database:create
php bin/console doctrine:migrations:migrate
```

### Lancer l'application

```bash
php bin/console server:run
```

Ouvrez votre navigateur sur: **http://localhost:8000**

---

## 👤 Créer un Compte

### 1. Pour les Étudiants

1. Cliquez sur **"Inscription"** en haut à droite
2. Sélectionnez **"Étudiant"**
3. Remplissez les informations:
   - **Nom complet:** Votre nom
   - **Email:** Votre adresse email
   - **Mot de passe:** Votre mot de passe
   - **Niveau:** L1, L2, L3, M1 ou M2
   - **Spécialité:** Informatique, Mathématiques, etc.
4. Cliquez sur **"S'inscrire"**

### 2. Pour les Entreprises

1. Cliquez sur **"Inscription"**
2. Sélectionnez **"Entreprise"**
3. Remplissez les informations:
   - **Nom complet:** Votre nom
   - **Email:** L'email de l'entreprise
   - **Mot de passe:** Votre mot de passe
   - **Nom de l'entreprise:** Le nom officiel
   - **Secteur:** Informatique, Finance, etc.
4. Cliquez sur **"S'inscrire"**

---

## 🔐 Se Connecter

1. Cliquez sur **"Connexion"**
2. Entrez votre **email**
3. Entrez votre **mot de passe**
4. Cliquez sur **"Se connecter"**

---

## 📚 Tableau de Bord Étudiant

Après connexion, vous verrez:

### Navigation Principales

- 🔍 **Chercher un binôme** - Trouvez votre partenaire idéal
- 💼 **Offres de stage** - Consultez les offres disponibles
- 💬 **Messages** - Communiquez avec les autres utilisateurs
- 👤 **Profil** - Modifiez vos informations

---

## 🔍 Chercher un Binôme

### Étapes:

1. Cliquez sur **"Chercher un binôme"** dans le menu
2. (Optionnel) Filtrez par:
   - **Niveau:** L1, L2, L3, M1, M2
   - **Spécialité:** Votre domaine d'études
3. Cliquez sur **"Rechercher"**
4. Parcourez les résultats
5. Cliquez sur **"Ajouter comme binôme"** pour le profil qui vous intéresse

✅ **Fait!** Le binôme a été ajouté à votre liste.

---

## 💼 Consulter les Offres de Stage

### Étapes:

1. Cliquez sur **"Offres de stage"**
2. Consultez la liste des offres avec:
   - 📝 **Titre** de l'offre
   - 🏢 **Nom de l'entreprise**
   - 🏭 **Secteur d'activité**
   - 📅 **Date de publication**
3. Cliquez sur **"Postuler"** pour une offre

✅ **Fait!** Votre candidature a été enregistrée.

---

## 💬 Utiliser la Messagerie

### Envoyer un Message:

1. Allez sur le profil d'un étudiant/entreprise
2. Cliquez sur **"Envoyer un message"**
3. Écrivez votre message
4. Cliquez sur **"Envoyer"**

### Consulter les Messages:

1. Cliquez sur **"Messages"** dans le menu
2. Vous verrez tous les messages reçus
3. Cliquez sur **"Répondre"** pour répondre
4. Écrivez votre réponse
5. Cliquez sur **"Envoyer"**

---

## 👤 Gérer Mon Profil

### Pour un Étudiant:

1. Cliquez sur **"Profil"** dans le menu
2. Consultez vos informations:
   - Nom, email, niveau, spécialité
   - Vos binômes associés
3. Cliquez sur **"Modifier le profil"**
4. Mettez à jour:
   - **CV/Lien professionnel:** Lien vers votre CV
   - **Informations supplémentaires:** Vos compétences
5. Cliquez sur **"Sauvegarder"**

---

## 📢 Tableau de Bord Entreprise

Après connexion en tant qu'entreprise:

### Navigation Principales

- 📢 **Créer une offre** - Publiez une offre de stage
- 👥 **Candidatures** - Gérez les candidatures
- 👤 **Profil** - Modifiez vos informations

---

## 📝 Créer une Offre de Stage

### Étapes:

1. Cliquez sur **"Tableau de bord"** dans le menu
2. Cliquez sur **"Créer une offre"**
3. Remplissez:
   - **Titre:** Ex. "Développeur Web Junior"
   - **Description:** Détaillez la position, les responsabilités, les compétences
4. Cliquez sur **"Publier l'offre"**

✅ **Fait!** L'offre est maintenant visible aux étudiants.

---

## 👥 Gérer les Candidatures

### Consulter les Candidatures:

1. Cliquez sur **"Candidatures"** dans le menu
2. Vous verrez un tableau avec:
   - 📝 **Nom de l'étudiant**
   - 💼 **Offre de stage**
   - 📅 **Date de candidature**
   - 🔄 **Statut actuel**
3. Pour chaque candidature, vous pouvez:
   - ✅ Cliquez **"Accepter"** pour valider
   - ❌ Cliquez **"Rejeter"** pour refuser

---

## 📊 Cas d'Utilisation Complets

### Scénario 1: Étudiant Cherche un Binôme

```
1. S'inscrire → Tableau de bord
2. Cliquer sur "Chercher un binôme"
3. Filtrer par niveau/spécialité
4. Cliquer sur "Ajouter comme binôme"
5. Voir le binôme dans le profil
```

### Scénario 2: Étudiant Postule à une Offre

```
1. S'inscrire → Tableau de bord
2. Cliquer sur "Offres de stage"
3. Consulter les offres disponibles
4. Cliquer sur "Postuler"
5. Vérifier la candidature dans le profil
```

### Scénario 3: Entreprise Publie une Offre

```
1. S'inscrire → Tableau de bord
2. Cliquer sur "Créer une offre"
3. Remplir titre et description
4. Cliquer sur "Publier l'offre"
5. Consulter les candidatures
```

### Scénario 4: Communication Entre Utilisateurs

```
1. Aller sur le profil d'un autre utilisateur
2. Cliquer sur "Envoyer un message"
3. Écrire le message
4. Cliquer sur "Envoyer"
5. Le destinataire reçoit le message
6. Il peut répondre via "Messages"
```

---

## 💡 Conseils d'Utilisation

### Pour les Étudiants:

- ✅ Complétez votre profil avec un CV
- ✅ Décrivez vos compétences et intérêts
- ✅ Recherchez des binômes avec vos mêmes intérêts
- ✅ Postulez à plusieurs offres
- ✅ Restez en contact avec les entreprises

### Pour les Entreprises:

- ✅ Publiez des offres détaillées
- ✅ Répondez rapidement aux candidatures
- ✅ Complétez le profil de l'entreprise
- ✅ Consultez régulièrement les nouvelles candidatures
- ✅ Communiquez clairement avec les candidats

---

## ⚙️ Paramètres et Personnalisation

### Modifier le Profil:

1. Allez dans **"Profil"**
2. Cliquez sur **"Modifier le profil"**
3. Mettez à jour les champs
4. Cliquez sur **"Sauvegarder"**

### Changer le Mot de Passe:

⚠️ **Fonctionnalité à venir**

---

## 🆘 Dépannage

### J'ai oublié mon mot de passe

⚠️ **Fonctionnalité à venir** - Contactez l'administrateur

### Je ne peux pas me connecter

1. Vérifiez votre email
2. Vérifiez votre mot de passe
3. Vérifie que le compte existe (sinon inscrivez-vous)

### L'application ne se charge pas

1. Vérifiez que le serveur est en cours d'exécution
2. Vérifiez l'URL: `http://localhost:8000`
3. Videz le cache du navigateur
4. Redémarrez le serveur

### Les messages ne s'affichent pas

1. Rafraîchissez la page (F5)
2. Vérifiez votre connexion internet
3. Assurez-vous que le destinataire existe

---

## 📞 Support

Pour toute aide supplémentaire:
- 📧 Email: support@jumelage-etudiants.com
- 🐛 Signalez les bugs: github.com/jumelage/issues
- 📚 Consultez la documentation: README.md

---

## 🎓 À Propos

**Plateforme de Jumelage d'Étudiants** - Version 1.0
Créée en 2026 pour faciliter la collaboration entre étudiants et entreprises.

---

**Bonne utilisation!** 🚀

