---
name: ife-graphs
description: Graphiques ggplot pour les publications IFE (working paper, policy brief, blog, EcoGraph) — applique tout le skill `ofce-graphs` (theme_ofce, ofce_caption, scale_ofce_date, girafy, tabsetize, sourcoise) avec une seule différence, les couleurs - palettes IFE (design system, en bêta) par défaut, palettes OFCE en alternative. À utiliser pour créer, corriger ou mettre aux normes un graphique, ou choisir des couleurs.
metadata:
  author: IFE / OFCE
  version: "0.1"
---

# Graphiques IFE

**Suivre intégralement le skill `ofce-graphs`** (fonctions, ordre de construction, légendes,
interactivité, exemples). Ce skill ne change qu'une chose : **les couleurs**. Les normes générales
(ce qu'on refuse, tableaux, langue, PDF) sont dans le skill `ife-normes`.

Si `ofce-graphs` n'est pas disponible, les skills ne sont pas à jour :
`ofce::install_assistant_skills(to = "all")`.

## Couleurs : IFE d'abord, OFCE possible

1. Si la personne a exprimé une préférence (ou si le document utilise déjà une famille), la suivre.
2. Sinon, utiliser les **palettes IFE** (bêta) et l'écrire, une fois, dans la réponse :

   > J'ai utilisé les couleurs IFE, **en version bêta** : leurs valeurs peuvent encore changer.
   > Les couleurs OFCE (`ofce_palette()`) sont aussi disponibles si vous les préférez.

3. **Pays** : `scale_color_pays()` dans tous les cas (même pays, même couleur partout).
4. Une seule famille par document ; une couleur garde le même sens d'un graphique à l'autre.

Les fonctions `ife_*` ne sont pas encore dans `{ofce}` : définir les vecteurs dans le chunk de
chargement (ou `rinit.r`), après avoir vérifié `exists("ife_cat")`.

```r
ife_cat   <- c("#21606E", "#E39A14", "#B42400", "#44C0C7", "#8D4B9C")   # barres, aires (5 max)
ife_autres <- "#B4B1B8"                                                  # « Autres »
ife_lines <- c("#1D7F8C", "#7D0000", "#A26800", "#622B6F", "#5F7F00", "#4C4851")  # courbes
ife_ref   <- "#29242F"                                                   # série de référence
ife_seq   <- c("#96DCF8", "#44C0C7", "#1D7F8C", "#21606E", "#29242F")    # faible → fort
ife_div   <- c("#7D0000", "#B42400", "#FFBBA9", "#E3E2E4", "#96DCF8", "#1D7F8C", "#21606E")  # − / 0 / +
```

Choisir la palette selon la question (catégories, évolution, intensité, écart à zéro) et prendre
les couleurs **dans l'ordre**. Si une série domine visuellement ou si plus de cinq couleurs sont
nécessaires, regrouper en « Autres » ou passer en facettes.

Règles détaillées, 25 teintes, palettes ambre et mise en avant : skill `ife-normes`,
`references/couleurs.md`. Page d'aide : <https://ife.eco/help/production/couleurs.html>.

Si aucune palette IFE ni OFCE ne convient (cas rare), `PrettyCols` est installé avec `{ofce}` :
le proposer, sans l'imposer.
