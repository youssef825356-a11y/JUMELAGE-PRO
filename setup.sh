#!/bin/bash

# Script de démarrage de la plateforme de jumelage d'étudiants

echo "🎓 Installation de la Plateforme de Jumelage d'Étudiants"
echo "========================================================"

# Vérifier si Composer est installé
if ! command -v composer &> /dev/null; then
    echo "❌ Composer n'est pas installé. Veuillez l'installer d'abord."
    exit 1
fi

# Étape 1: Installer les dépendances
echo ""
echo "📦 Étape 1: Installation des dépendances..."
composer install

# Étape 2: Créer la base de données
echo ""
echo "🗄️  Étape 2: Création de la base de données..."
php bin/console doctrine:database:create --if-not-exists

# Étape 3: Exécuter les migrations
echo ""
echo "📚 Étape 3: Exécution des migrations..."
php bin/console doctrine:migrations:migrate --no-interaction

# Étape 4: Vider le cache
echo ""
echo "🧹 Étape 4: Nettoyage du cache..."
php bin/console cache:clear

echo ""
echo "✅ Installation terminée!"
echo ""
echo "🚀 Pour démarrer le serveur, exécutez:"
echo "   php bin/console server:run"
echo ""
echo "   L'application sera disponible sur: http://localhost:8000"
echo ""
