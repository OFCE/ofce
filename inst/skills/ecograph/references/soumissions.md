# Reprendre une soumission

Les soumissions arrivent sous toutes les formes. Dans tous les cas : créer le dossier depuis le
modèle (`_template/20261231_XX_eg/`), y transposer le contenu, et noter au passage tout ce qui
manque ou a été modifié, pour le message à l'auteur.

## 1. Ancien format `GraphOftheWeek_Relecture`

Fichier `relecture/graph_AAAA_SS_xx.qmd` (+ `relecture/data/…`).

| Ancien | Nouveau |
|---|---|
| `relecture/graph_2026_47_pc.qmd` | `graphs/2026/20261123_PC_eg/20261123_PC_eg.qmd` (date du lundi de la semaine 47) |
| `relecture/data/data_2026_47_pc.xlsx` | `graphs/…/data/` (même fichier) ; corriger le chemin dans le code |
| `categories: [..., "EcoGraph"]` | retirer « EcoGraph » |
| `urlblog: …ofce.sciences-po.fr/blog2024/fr/2026/20261123_PC_ecograph` | `https://www.ofce.fr/blog2024/fr/2026/20261123_PC_eg.html` |
| `format: ecograph-typst: default` | bloc `format` + `share` + `image` + `freeze` du modèle, puis `::: {#socialshare}` |
| chunk `script graphique` | label `nofig-ecograph` |
| `LG <- …` dans `setup`, chunks `texte-fr` / `texte-en` avec `cat(r"(…)")` | texte français dans `::: analyse` du `.qmd` ; texte anglais dans `::: analyse` du `.en.qmd` ; supprimer `LG` |
| blocs `content-visible` vides en bas du modèle | supprimer |
| `lang: en` dans un fichier unique | créer les deux fichiers |

## 2. Pull request sur l'ancien ou le nouveau dépôt

Lire le diff, puis traiter le `.qmd` comme en 1 ou le vérifier contre `structure.md`. Les
corrections se proposent dans la PR (même branche), pas sur `main`.

## 3. Fichier Word

Un `.docx` contient en général le texte d'analyse, parfois le titre, la description, le code collé,
la traduction des éléments du graphique, une image.

- Extraire le texte : `pandoc fichier.docx -t gfm --extract-media=media -o extrait.md`.
- Ranger : titre → `title` ; texte → `::: analyse` ; code collé → voir 4 (le recopier dans le
  `.qmd`, jamais l'exécuter tel quel sans relecture) ; traductions → `.en.qmd`.
- Les guillemets typographiques et apostrophes courbes de Word sont corrects en français : les
  garder dans le texte, mais vérifier qu'ils ne se sont pas glissés dans le **code** (`“` au lieu
  de `"`).
- Une image dans le Word sans données → voir 6.

## 4. Script R autonome

Typique : `rm(list = ls())`, `library(data.table)`, polices Windows (`windowsFonts`), couleurs
maison, téléchargement en direct, export `writexl`/`ggsave`, plusieurs panneaux.

- Garder la **logique de données**, jeter la **mise en forme** :
  - téléchargement (Eurostat, Insee…) → `data/donnees.r` + `sourcoise` ;
  - `data.table` peut rester, mais finir en tibble au format long ;
  - supprimer `rm(list = ls())`, `setwd()`, `windowsFonts()`, `theme_*()` maison, tailles et polices
    codées en dur, `ggsave()`, exports Excel ;
  - couleurs → palette IFE par défaut (bêta), OFCE possible (voir `ife-graphs`) :
    demander la préférence, sinon prendre IFE et le dire.
- Plusieurs panneaux : `{patchwork}` sous une seule `ofce_caption()`, en gardant `fig-asp: 0.85` ;
  si c'est illisible à cette taille, proposer à l'auteur de garder un seul panneau.
- Vérifier que le graphique refait dit **la même chose** que l'image d'origine (mêmes séries,
  mêmes périodes, mêmes ordres de grandeur) et signaler tout écart.

## 5. Fichier Excel

- Données : repérer l'onglet et la plage utiles, les lire avec `readxl` (`sheet =`, `range =`) ;
  ne pas recopier les valeurs à la main dans le code.
- Graphique Excel inclus : il sert de **cahier des charges** (type, séries, couleurs voulues), on
  le refait en ggplot. Le rappeler à l'auteur : un EcoGraph est publié avec son code, donc pas de
  graphique Excel.
- Dates Excel numériques : `as.Date(x, origin = "1899-12-30")`.

## 6. Image seule (PNG, JPG, capture)

On ne publie pas une image : le code et les données sont publiés avec le graphique.

- **Demander les données** à l'auteur (fichier Excel ou CSV, source exacte et date de
  téléchargement). C'est le premier point du message.
- En attendant, on peut préparer le dossier, le YAML, le texte, et un squelette de graphique qui
  reprend la forme de l'image (type, séries, axes, palette), avec un commentaire
  `## DONNÉES À FOURNIR PAR L'AUTEUR`. **Ne jamais relever les valeurs sur l'image** pour
  fabriquer des données.

## Le message à l'auteur

Terminer par un message court, poli, en français, que la personne peut copier :

- ce qui manque (données, numéro, texte anglais, texte alternatif, description trop longue…) ;
- ce qui a été changé et pourquoi (palette, camembert remplacé par des barres, double axe
  remplacé par deux panneaux, titre raccourci…), avec la raison en une phrase ;
- ce qui doit être **validé** par l'auteur (traduction proposée des éléments du graphique,
  chiffres de la lecture, mots-clés choisis).
