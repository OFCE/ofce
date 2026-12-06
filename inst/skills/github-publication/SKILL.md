---
name: github-publication
description: Accompagne un chercheur IFE/OFCE dans GitHub et la mise en ligne de sa publication — compte et organisation OFCE, cloner un dépôt avec GitHub Desktop, commit, push, pull, branches, pull request, fichiers trop lourds, .gitignore, puis le circuit de publication avec {ofceweb} (render, publish en staging, relecture Hypothes.is, registry_request, publication définitive, mise à jour et news.qmd) pour working paper, policy brief, billet de blog et EcoGraph. À utiliser pour toute question « comment j'enregistre / j'envoie / je mets en ligne / je soumets », pour un message d'erreur git ou GitHub, ou une mise en ligne qui ne marche pas.
metadata:
  author: IFE / OFCE
  version: "0.1"
---

# GitHub et mise en ligne

Les personnes qui demandent de l'aide ici ne sont pas des développeurs : expliquer chaque étape en
mots simples (un *commit* est un enregistrement, un *push* l'envoi sur GitHub), une étape à la
fois, en vérifiant que la précédente a marché. Privilégier **GitHub Desktop** et la **console R** ;
le terminal seulement si nécessaire.

**Ne jamais committer, pousser, fusionner ni publier à la place de la personne sans son accord
explicite**, et ne jamais pousser sur `main` d'un dépôt partagé (EcoGraph) : passer par une branche
et une pull request.

Guides humains (à donner en lien) : <https://ife.eco/help/logiciels/github.html>,
<https://ife.eco/help/logiciels/installation.html>, et pour chaque type de publication
<https://ife.eco/help/publications/>.

## Prérequis (une fois)

1. Compte GitHub (adresse pro, double authentification), membre de l'organisation **OFCE**
   (demander à Anissa, Paul, Elliot, Matteo ou Xavier Timbeau).
2. R, RStudio, Quarto, Git, GitHub Desktop, `gh` installés.
3. Git présenté : `usethis::use_git_config(user.name = "Prénom Nom", user.email = "…")`.
4. `gh auth login` dans le Terminal (répondre **Yes** à *Authenticate Git*), vérifier avec
   `usethis::git_sitrep()`. Une ligne `GITHUB_PAT=` dans `.Renviron` prend le pas : la supprimer.
5. Packages : `pak::pak("ofce/ofce")`, `pak::pak("ofceweb/ofceweb")`.

## Le geste de base, à chaque séance

| Quand | Dans GitHub Desktop |
|---|---|
| Avant de travailler | **Fetch origin**, puis **Pull origin** (récupère le travail des coauteurs) |
| Après avoir travaillé | onglet **Changes** : vérifier la liste (rien d'inattendu, pas de fichier énorme) → message court (« Ajoute la section 3 ») → **Commit to …** → **Push origin** |

Tant que ce n'est pas poussé, ça n'existe que sur l'ordinateur : pas de sauvegarde, pas de partage,
et la mise en ligne repart de la dernière version poussée.

Problèmes courants : [references/depannage.md](references/depannage.md).

## Le circuit par type de publication

Détail : [references/circuits.md](references/circuits.md).

- **Working paper / policy brief** — un dépôt par publication (`OFCE/wp-initiales-motcle`) :
  `setup_wp()` → rédiger → commit/push → `ofceweb::render()` (vérifier) → `ofceweb::publish()`
  (staging, mot de passe) → relecture Hypothes.is → `ofceweb::registry_request()` + courriel de
  validation transféré aux responsables → `setup_wp()` + `publish()` (version définitive) →
  mises à jour décrites dans `news.qmd`.
- **EcoGraph** — dépôt commun `OFCE/EcoGraph` : branche à soi → dossier du post → rendu local →
  commit (avec `_freeze/` et `data/.sourcoise/`) → push → pull request vers `main`. Voir le skill
  `ecograph`.
- **Billet de blog** — `ofce::setup_blog()` → rédiger → transmettre et suivre la relecture
  (<https://ife.eco/help/publications/blog.html>).

Avant toute soumission ou publication : lancer le skill `ife-check`.
