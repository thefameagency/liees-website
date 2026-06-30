# Site web LIÉ•E•S — V1

Site vitrine de l'association LIÉ•E•S (Luttes Intersectionnelles pour l'Éducation, l'Équité et la Solidarité).

## Stack

- Next.js 15 (App Router)
- TypeScript
- Tailwind CSS 4
- Contenu en fichiers TypeScript (migration Sanity prévue)

## Démarrage

```bash
npm install
npm run dev
```

Ouvrir [http://localhost:3000](http://localhost:3000)

## Modifier les contenus

| Élément | Fichier |
|---------|---------|
| Navigation, contact, réseaux | `src/content/site.ts` |
| Page d'accueil | `src/content/pages/home.ts` |
| L'association | `src/content/pages/association.ts` |
| Agir avec nous | `src/content/pages/agir.ts` |
| Nous rejoindre | `src/content/pages/join.ts` |
| Articles | `src/content/articles/posts/` puis `src/content/articles/index.ts` |

## Ajouter un article

1. Créer `src/content/articles/posts/mon-article.ts`
2. Exporter un objet `Article` (voir les exemples existants)
3. L'importer dans `src/content/articles/index.ts`

## Charte graphique

- Palette : `src/lib/brand.ts` et `src/content/site.ts`
- Logo simplifié (favicon) : `public/favicon.svg`
- Cercles dégradés (footer) : composant `BrandCircles`
- Références visuelles : `public/brand/`

## Pages

- `/` — Accueil
- `/association` — L'association
- `/agir-avec-nous` — Interventions
- `/articles` — Articles & ressources
- `/nous-rejoindre` — Bénévolat & stages
- `/contact` — Contact
- `/mentions-legales` — À compléter
- `/politique-confidentialite`

## Déploiement

```bash
npm run build
npm start
```

Variable d'environnement optionnelle : `NEXT_PUBLIC_SITE_URL=https://votre-domaine.fr`
