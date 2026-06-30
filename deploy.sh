#!/bin/bash
# Script de déploiement LIÉ•E•S — lancez après avoir installé Node + Git
set -e
cd "$(dirname "$0")"

echo "=== LIÉ•E•S — Déploiement ==="

if ! command -v node >/dev/null 2>&1; then
  echo "❌ Node.js manquant. Installez-le sur https://nodejs.org"
  exit 1
fi

if ! command -v git >/dev/null 2>&1; then
  echo "❌ Git manquant. Lancez : xcode-select --install"
  exit 1
fi

echo "→ Installation des dépendances..."
npm install

echo "→ Vérification du build..."
npm run build

if [ ! -d .git ]; then
  echo "→ Initialisation Git..."
  git init
  git add .
  git commit -m "Site V1 LIÉ•E•S"
  echo ""
  echo "✅ Git initialisé."
  echo "   Créez un repo sur https://github.com/new puis :"
  echo "   git remote add origin https://github.com/VOTRE-COMPTE/liees-website.git"
  echo "   git push -u origin main"
  echo ""
fi

echo "→ Déploiement Vercel..."
echo "   (Connexion Vercel requise la première fois)"
npx vercel --prod

echo ""
echo "✅ Terminé ! Partagez l'URL affichée ci-dessus avec l'équipe."
