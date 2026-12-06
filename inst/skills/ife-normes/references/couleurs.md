# Couleurs : palettes IFE et OFCE

## Quelle palette ?

- **IFE** (par défaut, **en bêta**) : design system IFE (maquette Figma de Cécile, septembre 2026).
  Les planches graphiques y sont marquées « proposition à valider » : les valeurs ci-dessous
  peuvent changer, et il n'existe pas encore de fonctions R. Toujours préciser que c'est une
  version bêta.
- **OFCE** (toujours acceptée) : `ofce_palette(n)` (bleu `#185CA1` / rouge `#D40F14` pour
  `n <= 2`, jusqu'à 8 couleurs), `ofce_palette_seq(n = )`, `ofce_palette_div(n = )` (toujours
  nommer `n`), `scale_color_pays()` pour les pays.
- **Autres** (cas rare) : `PrettyCols` (installé avec `{ofce}`, ex. `prettycols("Joyful")`), si ni
  IFE ni OFCE ne conviennent. Le proposer, sans l'imposer.

Si la personne ou le document a déjà une préférence : la suivre. À défaut, prendre IFE et le dire :

> J'ai utilisé les couleurs IFE, **en version bêta** : leurs valeurs peuvent encore changer.
> Les couleurs OFCE (`ofce_palette()`) sont aussi disponibles si vous les préférez.

**Graphiques par pays** : `scale_color_pays()` reste la règle (même pays, même couleur partout),
quelle que soit la palette du reste du document.

Une seule famille par document, et une couleur garde le même sens d'un graphique à l'autre.

Les fonctions R `ife_cat`, `ife_lines`, `ife_linetype`, `ife_shape` sont prévues dans `{ofce}` mais
**pas encore disponibles** : en attendant, définir les vecteurs ci-dessous dans le chunk de
chargement (ou le `rinit.r` du projet). Vérifier avec `exists("ife_cat")` avant de les utiliser.

## Règles d'accessibilité retenues

1. **Le texte se lit** : contraste 4,5:1 (3:1 pour un texte gras ≥ 19 px).
2. **Les formes se voient** : 3:1 contre le fond (d'où les teintes claires réservées aux aplats).

Le design system propose aussi « la couleur n'est jamais seule » (étiquette, type de trait,
marqueur ou motif pour chaque série) et « une alternative existe » (`fig-alt` systématique,
données téléchargeables). **Non retenues pour l'instant** : ne pas les imposer ; on peut les
proposer comme amélioration.

## Palettes d'usage IFE (bêta)

On choisit la palette selon la question posée par le graphique, puis on prend les couleurs **dans
l'ordre**.

```r
## 1. Catégorielle — barres, aires (5 couleurs max ; au-delà, « Autres » en neutre-200)
ife_cat <- c("#21606E", "#E39A14", "#B42400", "#44C0C7", "#8D4B9C")
ife_autres <- "#B4B1B8"

## 2. Courbes et points — séries temporelles (teintes 300-400 seulement), + référence
ife_lines <- c("#1D7F8C", "#7D0000", "#A26800", "#622B6F", "#5F7F00", "#4C4851")
ife_ref   <- "#29242F"                     # série de référence : trait plus épais, sans marqueur
ife_linetype <- c("solid", "dashed", "dotted", "dotdash", "longdash", "twodash")
ife_shape    <- c(21, 22, 24, 23, 4, 3)    # 21-25 : fill = couleur, colour = "white"

## 3. Séquentielle — faible → fort (taux, cartes de chaleur)
ife_seq <- c("#96DCF8", "#44C0C7", "#1D7F8C", "#21606E", "#29242F")
## 3 bis. Séquentielle ambre — seconde mesure à côté d'une carte pétrole
ife_seq_ambre <- c("#FDD7A6", "#E39A14", "#A26800", "#663900")

## 4. Divergente — rouge OFCE négatif, pétrole CEPII positif, neutre au centre (0)
ife_div <- c("#7D0000", "#B42400", "#FFBBA9", "#E3E2E4", "#96DCF8", "#1D7F8C", "#21606E")

## 5. Mise en avant — une série vive (libellé en gras), le reste en gris
ife_focus <- c(serie = "#7D0000", contexte = "#B4B1B8", libelles = "#757378")
```

- Courbes : `linewidth` ≥ 0,5. Types de trait et marqueurs (`ife_linetype`, `ife_shape`) :
  **facultatifs**, utiles si le graphique doit se lire en noir et blanc.
- Motifs `{ggpattern}` pour barres et aires (`none`, `stripe` 45°, `circle`, `stripe` 0°,
  `crosshatch` 0°, `stripe` −45°) : **facultatifs**, même raison.
- Divergente : toujours écrire le signe des valeurs.

## Les 25 teintes IFE (bêta)

| Famille | 100 | 200 | 300 | 400 | 500 |
|---|---|---|---|---|---|
| Pétrole (CEPII) | `#96DCF8` | `#44C0C7` | `#1D7F8C` | `#21606E` | |
| Rouge (OFCE) | `#FFBBA9` | `#FA512E` | `#B42400` | `#7D0000` | |
| Violet | `#EBCBF2` | `#C68BD3` | `#8D4B9C` | `#622B6F` | |
| Vert | `#DBEAAC` | `#AAC044` | `#5F7F00` | `#344C00` | |
| Ambre | `#FDD7A6` | `#E39A14` | `#A26800` | `#663900` | |
| Neutre | `#E3E2E4` | `#B4B1B8` | `#757378` | `#4C4851` | `#29242F` |

- Teintes **100 et 200** : claires ; à réserver aux aplats larges (barres, aires, cartes) ; texte
  posé dessus en anthracite `#29242F`.
- Teintes **300 et plus** : pour courbes et marqueurs ; texte posé dessus en blanc.
- Le design system prévoit un **contour** (teinte 300 de la même famille) autour des formes en
  teinte 100-200 : **non retenu pour l'instant**, ne pas l'appliquer. Piste à rediscuter.

## Couleurs de charte (pas pour les données)

Anthracite `#29242F`, gris clair `#E3E2E4`, bordeaux OFCE `#7D0000`, turquoise CEPII `#21606E`.
Les couleurs de catégorie du site (blog, EcoGraph, working paper…) sont **décoratives** : ne pas
les utiliser pour coder des données.
