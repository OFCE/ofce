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

Fonctions de `{ofce}` (≥ 1.3.50), qui marchent comme `ofce_palette()` :

```r
ife_palette(n)                       # barres, aires : 5 couleurs max, dans l'ordre
ife_palette(n, autres = TRUE)        # + gris « Autres » en dernier
ife_palette(n, usage = "courbes")    # courbes et points : 6 couleurs max
ife_palette_ref()                    # série de référence (trait épais, sans marqueur)
ife_palette_seq(n)                   # faible → fort (famille = "ambre" en second)
ife_palette_div(n)                   # − / 0 / + (n impair : gris au centre)
ife_palette_focus()                  # c(serie, contexte, libelles) : une série mise en avant
ife_teintes("petrole", 300)          # une des 25 teintes
ife_linetypes(n); ife_shapes(n)      # facultatif : lecture en noir et blanc

ggplot(data, aes(date, valeur, color = serie)) +
  geom_line() +
  scale_color_manual(values = ife_palette(3, usage = "courbes"))
```

Si `packageVersion("ofce") < "1.3.50"` : faire mettre `{ofce}` à jour
(`pak::pak("ofce/ofce")`) plutôt que de recopier des codes couleur.

Choisir la palette selon la question (catégories, évolution, intensité, écart à zéro) et prendre
les couleurs **dans l'ordre**. Si une série domine visuellement ou si plus de cinq couleurs sont
nécessaires, regrouper en « Autres » ou passer en facettes.

Règles détaillées, 25 teintes, palettes ambre et mise en avant : skill `ife-normes`,
`references/couleurs.md`. Page d'aide : <https://ife.eco/help/production/couleurs.html>.

Si aucune palette IFE ni OFCE ne convient (cas rare), `PrettyCols` est installé avec `{ofce}` :
le proposer, sans l'imposer.
