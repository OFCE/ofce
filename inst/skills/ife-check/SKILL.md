---
name: ife-check
description: Contrôle la conformité d'une publication IFE/OFCE (working paper, policy brief, billet de blog, EcoGraph, version anglaise) avant soumission ou mise en ligne — YAML et métadonnées, données et sourcoise, graphiques (caption, titre, interdits comme camembert et double axe), tableaux, renvois croisés, bibliographie, localisation anglaise, PDF typst, fichiers lourds — avec un script R de contrôles automatiques puis une relecture guidée. Rend un rapport classé (bloquant / à corriger / à vérifier) sans rien modifier. À utiliser quand on demande de « vérifier », « relire », « contrôler », « valider » un document ou un dépôt, avant un publish(), une pull request ou un registry_request(), et à la fin des skills ecograph et wp-conversion.
metadata:
  author: IFE / OFCE
  version: "0.1"
---

# Contrôle de conformité IFE

Le contrôle **ne modifie rien** : il produit un rapport. Les corrections se proposent ensuite, une
par une ou en bloc, avec l'accord de la personne. Les règles de référence sont dans le skill
`ife-normes` (et `ecograph`, `metadonnees-qmd`, `wp-conversion` pour leur domaine) : en cas de
doute sur une règle, s'y reporter plutôt que d'improviser.

## 1. Contrôles automatiques

Lancer le script fourni avec ce skill sur le dossier du projet (ou d'un post EcoGraph) :

```r
source("<dossier de ce skill>/scripts/ife_check.R")
print_ife_check(ife_check("chemin/du/projet"))
```

ou dans un terminal : `Rscript <dossier de ce skill>/scripts/ife_check.R chemin/du/projet`.

Il repère notamment : dates `today`/`last-modified`, valeurs d'exemple du modèle, mots-clés hors
`ofce::keywords`, auteurs mal placés (WP), téléchargements dans le `.qmd`, `fig-width`, chemins
absolus, camemberts, doubles axes, polices codées en dur, renvois en dur (« graphique 3 »), titres
de figure en gras, images sans label, citations absentes du `.bib`, clés en double, cache
`sourcoise` manquant, fichiers > 90 Mo, renvois cassés `?@` et erreurs dans le HTML déjà rendu ;
pour l'EcoGraph : description > 295 caractères, titre trop long, `nb`, `freeze`, labels `nofig-`,
`licence_auteur()`, `fig-alt`, nom de dossier ; pour une version anglaise : virgule décimale et
texte français restants.

Le script est un **filet**, pas un juge : un constat « VÉRIFIER » peut être légitime. Le lire,
le confirmer dans le fichier, puis le reporter ou l'écarter.

## 2. Relecture guidée (ce que le script ne voit pas)

Passer la liste [references/grille.md](references/grille.md) : cohérence du message, lecture
chiffrée exacte, choix du type de graphique, palette, traduction, mise en page du PDF page par
page, etc. Rendre le document d'abord si ce n'est pas fait (`ofceweb::render()` pour WP/PB ;
`quarto render <post>.qmd` pour un EcoGraph).

## 3. Le rapport

Présenter les constats en trois groupes, chacun avec fichier:ligne, le problème, **pourquoi** c'est
un problème (une phrase) et la correction proposée :

- **Bloquant** — empêche la publication (valeur d'exemple, données absentes, renvoi cassé, fichier
  trop lourd, description EcoGraph trop longue, erreur au rendu) ;
- **À corriger** — écart aux normes (camembert, double axe, téléchargement dans le `.qmd`, date
  `today`, version anglaise avec virgules…) ;
- **À vérifier** — à trancher par un humain.

Terminer par : ce qui est conforme (en une ligne), puis la question « Voulez-vous que je corrige
les points bloquants et à corriger ? ». Pour une soumission d'un tiers (EcoGraph), proposer aussi
le message à l'auteur.
