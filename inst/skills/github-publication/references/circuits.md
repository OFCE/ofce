# Les circuits de publication

Source : <https://ife.eco/help/publications/> et les vignettes d'`{ofceweb}`. Si une fonction a
changé de comportement, la documentation d'`{ofceweb}` fait foi.

## Working paper

1. **Créer le dépôt** sur github.com : *New repository*, **Owner : OFCE**, nom
   `wp-initialesauteurs-unmotcle` (minuscules, sans accents), *Add a README*, pas de `.gitignore`.
2. **Cloner** dans GitHub Desktop (*File → Clone repository*), dans un dossier **hors
   OneDrive/Dropbox** (ils entrent en conflit avec git).
3. **Projet RStudio** : *File → New Project → Existing Directory* ; toujours ouvrir le projet par
   son `.Rproj`.
4. **`ofceweb::setup_wp()`** dans la console (`lang = "en"` pour un WP anglais,
   `hypothesis = TRUE` pour la relecture). Relançable sans risque : ne remplace pas les fichiers
   existants.
5. **Rédiger** dans `index.qmd` (annexes dans `annexes.qmd`), YAML selon `metadonnees-qmd`.
   Document existant à convertir : skill `wp-conversion`.
6. **Commit + push** à chaque séance.
7. **`ofceweb::render()`** pour voir le résultat (pas le bouton Render, qui ne produit pas la même
   chose) ; vérifier HTML et PDF.
8. **`ofceweb::publish()`** : mise en ligne en **staging**,
   `https://staging.ofce.fr/wp-…/v0/`, protégée par mot de passe (par défaut celui des stagings ;
   le changer : `gh secret set STATICRYPT_PASSWORD --repo OFCE/wp-…`). Suivi dans l'onglet
   **Actions** du dépôt ; quelques minutes.
9. **Relecture** : adresse + mot de passe aux relecteurs, avec un compte Hypothes.is membre du
   groupe privé. Corrections → commit/push → `publish()` (même adresse).
10. **`ofceweb::registry_request()`** une fois le WP validé scientifiquement : attribue le prochain
    numéro et envoie la demande aux responsables ; leur **transférer le courriel de validation**.
11. Demande acceptée : **`ofceweb::setup_wp()`** (récupère numéro et adresse) puis
    **`ofceweb::publish()`** → adresse définitive, sans mot de passe
    (`https://www.ofce.fr/wp/AAAA/NN/`). Committer et pousser les fichiers modifiés.
12. **Mise à jour** : modifier, décrire dans `news.qmd`, commit/push, `publish()`.

## Policy brief

Même circuit avec `ofceweb::setup_pb()` (guide en cours de rédaction : suivre le WP et signaler
les écarts).

## EcoGraph

1. Réserver une semaine et obtenir le numéro (`nb`) auprès d'Anissa ou Deniz.
2. Cloner `OFCE/EcoGraph` (première fois), puis à chaque EcoGraph : branche `main` → Fetch/Pull →
   **New branch** (`ecograph_AAAA_SS_initiales`) → **Publish branch**.
3. Créer le post depuis `_template/` (skill `ecograph`).
4. Rendre **en local** le post seul ; vérifier HTML et PDF.
5. Cocher le dossier du post, `_freeze/` correspondant et `data/.sourcoise/` ; **laisser de côté**
   les fichiers produits ailleurs (`_site/`, `.html`, `.pdf` hors du post).
6. Commit → Push → **Create Pull Request** vers `main`. Les corrections suivantes se poussent sur la
   même branche.
7. Calendrier : prêt le jeudi avant 15 h pour relecture ; publication le lundi par les responsables.

Pas à l'aise avec GitHub : envoyer le `.qmd` et tous les fichiers nécessaires (données, scripts,
images) à Anissa ou Deniz.

## Billet de blog

`ofce::setup_blog()` crée le dossier du billet ; rédiger, renseigner le YAML (remplacer
`date: today` par une date fixe), puis transmettre selon
<https://ife.eco/help/publications/blog.html>.
