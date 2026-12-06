---
name: ife-normes
description: Normes et façons de faire de l'IFE (OFCE, CEPII) pour les documents Quarto en R — données via sourcoise/source_data(), graphiques ggplot2 (ordre de construction, theme_ofce, ofce_caption, girafy), couleurs (palettes IFE et OFCE), tableaux gt, bibliographie BibTeX, versions anglaises, et ce qui est refusé (camemberts, double axe, captures d'écran…). À utiliser pour répondre à toute question « comment on fait à l'IFE/OFCE ? », pour relire ou corriger un graphique, un tableau, une bibliographie ou un graphique Excel, et avant d'écrire du code pour un working paper, un policy brief, un billet de blog, un EcoGraph ou une prévision.
metadata:
  author: IFE / OFCE
  version: "0.1"
---

# Les normes IFE/OFCE

Ce skill sert à deux choses : **appliquer** les normes en écrivant du code, et **les expliquer**
quand quelqu'un pose une question. Dans les deux cas, donner la règle *et sa raison* : les auteurs
sont des économistes, pas des graphistes, et une règle comprise est mieux appliquée.

Répondre dans la langue de la personne (français par défaut).

## Les principes en une page

1. **Tout est du code, rien n'est collé.** Graphiques en `{ggplot2}`, tableaux en `{gt}`, dans le
   `.qmd`. Pas de capture d'écran de tableau, pas d'image Excel collée (voir
   [references/excel.md](references/excel.md) pour la seule exception tolérée). **L'assistant ne
   fabrique ni ne corrige de graphique Excel** : il peut le vérifier et dire ce qui ne va pas, ou le
   refaire en R aux normes IFE si la personne donne ses données.
2. **Les données sont séparées du document.** Tout téléchargement (API Insee, Eurostat, DBnomics,
   FRED…) vit dans un script appelé par `source_data()` (alias de `sourcoise::sourcoise()`), jamais
   dans un chunk. Le cache est committé. Détail : skill `blog-data-scripts` et
   [references/donnees.md](references/donnees.md).
3. **Données en format long** (`tidyr::pivot_longer()`) : une ligne = une observation, une colonne
   pour la série. C'est ce que ggplot2 attend pour `aes(color = serie)`.
4. **Le thème fait la forme.** `theme_ofce()` (appliqué par `ofce::init_qmd()`) fixe polices et
   tailles ; on ne code jamais une police ou une taille absolue dans un chunk.
5. **Chaque graphique a sa légende complète** : `ofce_caption(source = , note = , lecture = )`.
6. **Interactif en HTML, statique en PDF** : on termine par `girafy()` ; le même code sert aux deux.
7. **Français partout** (virgule décimale, espace des milliers), sauf version anglaise : voir
   [references/langue.md](references/langue.md).

## Construire un graphique : l'ordre

On construit toujours dans le même ordre, pour que tout le monde relise vite le code de tout le
monde :

```
données (format long) → geoms → thème → scales → guides → annotate → labs → caption → girafy()
```

```r
(ggplot(data) +
   aes(x = date, y = valeur, color = serie, fill = serie) +
   geom_line(linewidth = 0.75) +
   geom_point_interactive(
     aes(tooltip = tooltip, data_id = str_c(serie, date)),
     shape = 21, size = 1.2, stroke = 0.4, color = "white",
     hover_nearest = TRUE, show.legend = FALSE) +
   theme_ofce(legend.position = "bottom") +
   scale_color_manual(aesthetics = c("color", "fill"), values = pal, name = NULL) +
   scale_ofce_date() +
   scale_y_continuous(labels = ~ str_c(fmt_val(.x, 0), " %")) +
   guides(color = guide_legend(nrow = 1)) +
   annotate("text", x = as.Date("2020-04-01"), y = -8, label = "Confinement",
            hjust = 0, size = 3) +
   labs(x = NULL, y = "Glissement annuel, en %") +
   ofce_caption(
     source = "Insee, comptes trimestriels, téléchargé le {date}",
     lecture = "Au deuxième trimestre 2020, …",
     note = "…")) |>
  girafy(r = 1.5)
```

- **Les parenthèses autour du ggplot sont obligatoires** : `|>` est prioritaire sur `+`, sans elles
  `girafy()` ne reçoit que la caption.
- Dans un projet où `init_qmd()` a déjà posé `theme_ofce()` (EcoGraph, blog récent), on ne le
  rappelle pas : les ajustements passent par `theme()`, à la même place dans l'ordre.
- **Pas de titre dans le graphique** : le titre est le `fig-cap` du chunk (renvoi `@fig-…`).
  **Seule exception : l'EcoGraph**, où le titre du YAML est le titre du graphique
  (`labs(title = titre_qmd)`) — voir le skill `ecograph`.
- Chunk : `#| label: fig-nom_court`, `#| fig-cap:`, `#| fig-asp: 0.61` (1 pour carré/carte),
  `#| fig-alt:` conseillé (texte alternatif : le message et les ordres de grandeur ; obligatoire
  dans un EcoGraph).
  Jamais `fig-width`/`fig-height`.

Détail des règles graphiques (dates, points, étiquettes directes, interactivité, tooltips) :
[references/graphiques.md](references/graphiques.md) et les skills `ife-graphs` et `ofce-graphs`.

## Ce qu'on refuse — et pourquoi

Quand une demande ou un fichier contient l'un de ces éléments, **le dire explicitement à la
personne, expliquer pourquoi** (oui, avec un peu de pédagogie appuyée : c'est voulu), puis proposer
l'alternative. Ne pas corriger en silence.

Liste complète et argumentaire : [references/interdits.md](references/interdits.md). Les deux
classiques :

- **Le camembert.** L'œil compare mal des angles et des aires : au-delà de trois parts, personne ne
  sait dire laquelle est la plus grosse. → barres horizontales triées.
- **Le double axe des ordonnées.** Deux échelles arbitraires permettent de faire dire n'importe
  quoi au croisement des courbes : le lecteur voit une corrélation fabriquée par le choix des
  bornes. → deux panneaux (`patchwork`, `facet_wrap(scales = "free_y")`) ou une base 100.

## Couleurs

Deux familles de palettes : **IFE** (design system de Cécile, **par défaut**, **en bêta** : valeurs
susceptibles de changer) et **OFCE** (`ofce_palette()`, charte historique, toujours acceptée). Si
la personne ou le document a déjà une préférence, la suivre ; à défaut, utiliser IFE et afficher
ce message :

> J'ai utilisé les couleurs IFE, **en version bêta** : leurs valeurs peuvent encore changer.
> Les couleurs OFCE (`ofce_palette()`) sont aussi disponibles si vous les préférez.

Code et fonctions : skill `ife-graphs` (qui s'appuie sur `ofce-graphs`).
Valeurs, règles d'usage (catégorielle, courbes, séquentielle, divergente, mise en avant), traits et
[references/couleurs.md](references/couleurs.md).

## Tableaux

`{gt}`, jamais de capture, rarement du markdown (seulement pour un petit tableau de texte). Les
helpers `ofce_tab_options()`, `ofce_fmt_decimal()`, `ofce_row_bold()`… :
[references/tableaux.md](references/tableaux.md).

## Bibliographie

`references.bib` à côté du `.qmd`, citations `[@cle]`, style fixé par le format (ne pas mettre de
`csl:`). Clés, champs, conversion depuis Word/Zotero/LaTeX :
[references/bibtex.md](references/bibtex.md).

## Le PDF (typst)

Le même `.qmd` donne le HTML et un PDF paginé. Un graphique ne se sépare jamais de son titre ni de
sa source, pas de titre seul en bas de page, pas de demi-page blanche due à un graphique trop
grand, pas de légende de tableau orpheline. Règles et vérification :
[references/pdf-typst.md](references/pdf-typst.md).

## Répondre à une question

- Chercher d'abord dans ce skill et ses références, puis dans les autres skills OFCE installés
  (`ife-ai`, `ife-graphs`, `ofce-graphs`, `blog-data-scripts`, `ecograph`, `wp-conversion`, `metadonnees-qmd`,
  `github-publication`).
- Renvoyer vers la documentation humaine quand elle existe :
  - aide technique IFE : <https://ife.eco/help/> (installation, GitHub, working paper, blog, EcoGraph) ;
  - manuels du package : <https://ofce.github.io/ofce/> (*Faire un graphique*, *Séries temporelles*,
    *Charte graphique*, *Le langage des graphiques*, *Faire un tableau*, *Quand tout va mal*).
- Si la question touche une règle qui n'est écrite nulle part, le dire plutôt qu'inventer, et
  suggérer de la faire trancher (Anissa, Xavier Timbeau).
- Ce skill, l'aide IFE et les manuels du package doivent dire la même chose : si l'un diverge,
  le signaler pour qu'on les mette à jour ensemble.
