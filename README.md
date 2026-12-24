# Betterer

Application web pour s'améliorer au quotidien, façon Tinder : une tâche est proposée à l'arrivée, un swipe à droite l'accepte, un swipe à gauche la refuse.

- **Accueil** : la carte à swiper et la quête globale « une tâche par jour » (série, +5 points par jour, +25 tous les 7 jours).
- **Tâches** : à faire, toutes, faites, avec filtres par catégorie et par effort. Ajout et import de tâches.
- **Récompenses** : solde de points, filtres par état et par prix.

Une seule page HTML autonome, sans build, responsive mobile first. Publiée avec GitHub Pages.

## Données

L'app travaille toujours sur le `localStorage` du navigateur (clé `quete-v1`), donc aussi hors ligne. Si `CLOUD` est rempli dans `index.html` et qu'on se connecte, elle garde en plus une copie dans Supabase et la fusionne entre appareils.

Mise en place, une seule fois :

1. Créer un projet Supabase, puis exécuter [`supabase/schema.sql`](supabase/schema.sql) dans **SQL Editor**.
2. Dans **Authentication > Users**, ajouter un utilisateur avec e-mail et mot de passe, déjà confirmé. Désactiver les nouvelles inscriptions dans les réglages d'**Authentication**.
3. Reporter l'adresse du projet et la clé **publishable** dans `CLOUD`. Elles sont publiques par nature. Ne jamais mettre dans le dépôt une clé **secret** ou `service_role`.

La connexion se fait par mot de passe et non par lien e-mail : sur iPhone, un lien s'ouvrirait dans Safari, pas dans l'app de l'écran d'accueil.
