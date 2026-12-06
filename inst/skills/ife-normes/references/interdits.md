# Ce qu'on refuse

Pour chaque point : le dire à la personne, expliquer pourquoi, proposer l'alternative. Le ton peut
être franchement pédagogique (« les camemberts, c'est non, et voici pourquoi »), jamais méprisant.

Liste tenue par l'équipe web : la compléter ici quand une nouvelle règle est tranchée.

## Graphiques

| Refusé | Pourquoi | À la place |
|---|---|---|
| **Camembert** (et donut) | L'œil humain compare très mal les angles et les aires : à partir de trois ou quatre parts, on ne sait plus laquelle est la plus grande, et les étiquettes finissent par porter toute l'information — autant faire un tableau. Impossible aussi de comparer deux camemberts côte à côte. | Barres horizontales triées par valeur ; barre empilée à 100 % pour une seule répartition ; points (dot plot) pour comparer plusieurs répartitions. |
| **Double axe des ordonnées** | Les deux échelles sont arbitraires : en déplaçant les bornes d'un axe, on fait se croiser ou s'écarter les courbes à volonté. Le lecteur voit une corrélation, un « décrochage » ou un « rattrapage » qui n'existent que par le choix des bornes. On ne sait plus non plus quelle courbe lire sur quel axe. | Deux panneaux alignés (`patchwork`, `facet_wrap(scales = "free_y")`), une base 100 commune, ou un nuage de points si c'est la relation qui compte. |
| **3D, ombres, dégradés de remplissage** | Ils déforment les proportions (une barre 3D au premier plan paraît plus grosse) sans rien apporter. | Le thème `theme_ofce()` tel quel. |
| **Titre dans l'image** (sauf EcoGraph) | Le titre est la légende Quarto (`fig-cap`) : numérotée, citée par `@fig-…`, lue par les lecteurs d'écran. Un titre dans l'image fait doublon et ne se traduit pas. | `#| fig-cap:` ; dans un EcoGraph, `labs(title = titre_qmd)`. |
| **`fig-width` / `fig-height`** | Taille fixe en pouces : le texte devient microscopique ou énorme selon la sortie. | `#| fig-asp:` (0,61 par défaut). |
| **Polices ou tailles codées en dur** | Elles cassent l'harmonie entre graphiques et ne suivent pas les sorties HTML/PDF. | `theme_ofce()` ; si besoin `rel()` dans `theme()`. |
| **Graphique sans source** | Un graphique sans source n'est pas vérifiable, et il circule seul (réseaux sociaux, reprises). | `ofce_caption(source = …)`, avec la date de téléchargement. |
| **Trop de séries** (plus de 5–6 couleurs) | Plus personne ne relie la couleur à la légende. | Regrouper en « Autres », mettre une série en avant et le reste en gris, ou facettes. |
| **Axe des y tronqué sur des barres** | La longueur de la barre est l'information : ne pas partir de zéro exagère les écarts. | Barres depuis zéro ; pour zoomer, une courbe ou des points. |
| **Échelle log non signalée** | Le lecteur lit des écarts linéaires. | `scale_y_log10()` autorisé, **en le disant dans la note**. |
| **Série quotidienne brute** sur plusieurs années | Illisible (bruit). | Agréger au mois ou au trimestre. |
| **Graphique fait sous Excel** | Pas reproductible, pas harmonisé, pas de code publié. | ggplot2. Toléré seulement s'il respecte *toutes* les règles de [excel.md](excel.md) — et c'est en général plus simple de demander à l'assistant de refaire le graphique en ggplot à partir des données. |

## Données et code

| Refusé | Pourquoi | À la place |
|---|---|---|
| **Téléchargement dans un chunk du `.qmd`** | Si l'API tombe ou change, le document ne se rend plus ; et chaque rendu retélécharge. | Script séparé + `source_data()` (skill `blog-data-scripts`). |
| **`rm(list = ls())`, `setwd()`, chemins absolus** (`C:/Users/…`) | Le code ne tourne que sur l'ordinateur de l'auteur. | Projet RStudio, chemins relatifs. |
| **Fichiers de plus de 90 Mo dans le dépôt** | GitHub refuse au-delà de 100 Mo. | `.gitignore`, ou un extrait des données. |
| **`insee::get_idbank_list()` dans un rendu** | Télécharge tout le catalogue Insee, fragile. | L'idbank directement (`get_insee_idbank("010777608")`). |

## Tableaux

| Refusé | Pourquoi | À la place |
|---|---|---|
| **Capture d'écran d'un tableau** (Excel, PDF) | Illisible par les lecteurs d'écran, non traduisible, flou, non copiable. | `{gt}`. |
| **Unités répétées dans chaque cellule** | Bruit visuel. | Unité dans l'en-tête ou la légende (« en % », « en Md€ »). |
| **Négatif signalé seulement en rouge** | Perdu en noir et blanc et pour les daltoniens. | Signe moins. |
| **Cellules vides pour espacer, fusions évitables** | Cassent la lecture par les lecteurs d'écran. | Groupes de lignes (`tab_row_group`), spanners. |

## Métadonnées

| Refusé | Pourquoi | À la place |
|---|---|---|
| **`date: today`** (ou `last-modified`) | La date change à chaque rendu : la publication « rajeunit » à chaque correction et le référencement est faux. | Date fixe `AAAA-MM-JJ`. |
| **Mots-clés hors liste** | Ils créent des catégories orphelines sur le site. | `ofce::keywords` (trois au maximum). |
