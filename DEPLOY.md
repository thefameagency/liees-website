# Mettre le site LIÉ•E•S en ligne

Guide pour partager une URL avec l'équipe.

## Prérequis (une seule fois)

### 1. Installer les outils développeur Apple (pour Git)

Une fenêtre s'est peut-être déjà ouverte. Sinon, dans le Terminal :

```bash
xcode-select --install
```

Cliquez sur **Installer** et attendez la fin (5–15 min).

### 2. Installer Node.js

Téléchargez la version LTS sur https://nodejs.org  
Ou avec Homebrew : `brew install node`

Vérifiez :
```bash
node --version
npm --version
```

---

## Méthode A — Vercel + GitHub (recommandée)

Mises à jour automatiques à chaque modification.

### Étape 1 : Créer le dépôt Git

```bash
cd ~/Projects/liees-website
git init
git add .
git commit -m "Site V1 LIÉ•E•S"
```

### Étape 2 : Créer un repo sur GitHub

1. Allez sur https://github.com/new
2. Nom : `liees-website`
3. **Private** (recommandé pour une preview équipe)
4. Ne cochez pas « Add README »
5. Créez le dépôt

Puis dans le Terminal (remplacez VOTRE-COMPTE) :

```bash
git remote add origin https://github.com/VOTRE-COMPTE/liees-website.git
git branch -M main
git push -u origin main
```

### Étape 3 : Déployer sur Vercel

1. https://vercel.com → **Sign Up** avec GitHub
2. **Add New Project** → importez `liees-website`
3. Framework : **Next.js** (détecté auto)
4. **Deploy**

Vous obtenez une URL du type : `https://liees-website.vercel.app`

### Étape 4 : Variable d'environnement (optionnel)

Vercel → Project → Settings → Environment Variables :

| Nom | Valeur |
|-----|--------|
| `NEXT_PUBLIC_SITE_URL` | `https://votre-url.vercel.app` |

Puis **Redeploy**.

---

## Méthode B — Vercel sans GitHub (plus rapide)

Depuis le dossier du projet :

```bash
cd ~/Projects/liees-website
npm install
npx vercel login
npx vercel
```

Répondez aux questions (lien au compte Vercel).  
URL de preview générée immédiatement.

Pour la version « production » de démo :

```bash
npx vercel --prod
```

---

## Méthode C — Lien temporaire (sans déploiement)

Si vous n'avez pas le temps d'installer les outils :

```bash
# Terminal 1
cd ~/Projects/liees-website
npm run dev

# Terminal 2
npx ngrok http 3000
```

Partagez l'URL `https://….ngrok.io` — valable tant que votre Mac reste allumé.

---

## Après la mise en ligne

- [ ] Tester sur mobile
- [ ] Vérifier les formulaires (ouverture du client mail)
- [ ] Compléter les mentions légales avant diffusion large
- [ ] Partager l'URL à l'équipe (Slack, mail, etc.)

## Mettre à jour le site

**Avec GitHub + Vercel :** modifiez les fichiers → `git add .` → `git commit -m "…"` → `git push`  
→ Vercel redéploie automatiquement (1–2 min).

**Sans GitHub :** `npx vercel --prod` après chaque modification.
